# Copyright (c) MEGVII Inc. and its affiliates. All Rights Reserved.
import torch
import torch.nn as nn

from .base import BaseQuantizer


class UniformQuantizer(BaseQuantizer):

    def __init__(self, bit_type, observer, module_type):
        super(UniformQuantizer, self).__init__(bit_type, observer, module_type)

    def TorchRound(self):
        """
        Apply STE to clamp function.
        """
        class identity_quant(torch.autograd.Function):
            @staticmethod
            def forward(ctx, input):
                out = torch.round(input)
                return out

            @staticmethod
            def backward(ctx, grad_output):
                return grad_output

        return identity_quant().apply

    def update_quantization_params(self, *args, **kwargs):
        self.q_max = self.observer.bit_type.upper_bound
        self.q_min = self.observer.bit_type.lower_bound
        self.eps = self.observer.eps
        self.max_val = nn.Parameter(self.observer.max_val, requires_grad=False)
        self.min_val = nn.Parameter(self.observer.min_val, requires_grad=False)

    def quant(self, inputs, scale=None, zero_point=None):
        # 确保 max_val 和 min_val 已经初始化且有效
        if self.max_val is None or self.min_val is None:
            self.max_val = inputs.max()
            self.min_val = inputs.min()

        # 检查 max_val 和 min_val 是否为空张量
        if self.max_val.numel() == 0 or self.min_val.numel() == 0:
            raise ValueError("max_val or min_val is an empty tensor!")

        print(f"max_val: {self.max_val}, min_val: {self.min_val}")

        # 计算 scale
        if self.max_val.item() == self.min_val.item():
            raise ValueError("max_val and min_val are equal! This will result in zero scale.")

        scale = (self.max_val - self.min_val) / float(self.q_max - self.q_min)
        scale.clamp_(self.eps)
        print(f"Calculated scale: {scale}")

        # 计算 zero_point
        zero_point = self.q_min - self.TorchRound()(self.min_val / scale)
        zero_point.clamp_(self.q_min, self.q_max)
        print(f"Calculated zero_point: {zero_point}")

        self.scale = scale
        self.zero_point = zero_point

        # 检查 scale 和 zero_point 是否为空
        if scale.numel() == 0:
            raise ValueError("Scale tensor is empty!")
        if zero_point.numel() == 0:
            raise ValueError("Zero point tensor is empty!")

        # 获取输入张量的形状
        input_shape = inputs.shape
        print(f"Input shape: {input_shape}, Scale shape: {scale.shape}, Zero point shape: {zero_point.shape}")

        # 如果 scale 和 zero_point 的形状不一致，则进行 reshape
        if scale.shape != input_shape:
            scale = scale.reshape(input_shape)
        if zero_point.shape != input_shape:
            zero_point = zero_point.reshape(input_shape)

        # 量化过程
        outputs = inputs / scale + zero_point
        outputs = self.TorchRound()(outputs).clamp(self.bit_type.lower_bound,
                                                   self.bit_type.upper_bound)
        return outputs

    def dequantize(self, inputs, scale=None, zero_point=None):
        if scale is None:
            scale = self.scale
        if zero_point is None:
            zero_point = self.zero_point
        range_shape = self.get_reshape_range(inputs)
        scale = scale.reshape(range_shape)
        zero_point = zero_point.reshape(range_shape)
        outputs = (inputs - zero_point) * scale
        return outputs

