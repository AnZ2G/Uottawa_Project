# DL_SuperResolution — Frequency-Inspired Transformer with LPIPS-Enhanced Optimization

This project explores and improves a recent Transformer-based single-image super-resolution (SISR) framework inspired by frequency-domain optimization, based on the work of:
**Ao Li, Le Zhang, Yun Liu, and Ce Zhu, ** “Exploring Frequency-Inspired Optimization in Transformer for Efficient Single Image Super-Resolution,” IEEE TPAMI, 2025.
On top of the original L1-based training objective, this project incorporates LPIPS perceptual loss, significantly improving visual fidelity and perceptual quality of the reconstructed high-resolution images.
The repository includes the full project report, modified training code, and comparison results.

## Repository Structure

DL_SuperResolution/
│
├── Essay & Presentation/
│   └── Project report (PDF) and presentation slides
│
├── Project/
│   └── Modified SR implementation based on the authors’ official code
│       (L1 loss + LPIPS loss, configuration files, scripts)
│
├── Result/
│   ├── Screenshots used in the report
│   ├── Original results (L1)
│   └── Improved results (L1 + LPIPS)
│
├── .gitignore
└── README.md


---

## Abstract
The main research directions in single image super-resolution (SISR) currently focus on CNNs and Transformers. Experiments have shown that these two networks emphasize different aspects of the task: CNNs are good at reconstructing high-frequency details, while Transformers are better at preserving low-frequency information. The CRAFT (Cross-refinement Adaptive Feature modulation Transformer) model effectively combines the strengths of both, enhancing pixel-level accuracy while ensuring the reconstruction of structural lines. However, existing evaluation metrics such as PSNR and SSIM tend to overlook high-level perceptual features. LPIPS is an effective metric for evaluating perceptual similarity. In our training process, we incorporated LPIPS into the loss function. This resulted in a slight decrease in PSNR and SSIM but led to a significant improvement in LPIPS and overall visual quality. Experimental results show that this approach improved LPIPS performance by 24.12%, while PSNR and SSIM decreased by only 3.40% and 3.58%.

---

## Experiment Setting

### Method Overview
Base Architecture: Frequency-Inspired Optimization Transformer (TPAMI 2025)

Improvement:
- Loss function modified from
 **L1 loss → L1 + LPIPS (weighted)**
- LPIPS computed using pretrained VGG-based perceptual embedding

Training Pipeline:
- Preprocess input LR/HR pairs
- Model forward pass
- Compute L1 + LPIPS loss
- Backpropagation and optimization

Evaluation:

- Visual inspection of texture detail recovery
- Side-by-side comparison stored in /Result/

### Training with LPIPS Loss
Total Loss : combine pixel-level L1 and perceptual LPIPS losses:
L_total = 0.1 × L1 + 0.9 × LPIPS

Training Setup:
- Scale factor: ×4
- Initial learning rate: 2e-4
- Batch size: 16
- Iterations: 10,000
- Model: Training based on CRAFT pretrained model
- LPIPS computed using VGG features
- Hardware: NVIDIA RTX 4090
Adding LPIPS increased computation cost, but provided large perceptual gains.

## Qualitative Comparison:

Each row in the following table provides links to the original image and its two reconstructed versions. All images are stored in: **Result/Figure**
| Dataset  | Image Name | Origin                                                      | L1 Loss Result                                          | L1 + LPIPS Result                                             |
| -------- | ---------- | ----------------------------------------------------------- | ------------------------------------------------------- | ------------------------------------------------------------- |
| Urban100 | U100_001   | <img src="Result/Figure/U100_001_Origin.png" width="160">   | <img src="Result/Figure/U100_001_L1.png" width="160">   | <img src="Result/Figure/U100_001_L1+LPIPS.png" width="160">   |
| Urban100 | U100_087   | <img src="Result/Figure/U100_087_Origin.png" width="160">   | <img src="Result/Figure/U100_087_L1.png" width="160">   | <img src="Result/Figure/U100_087_L1+LPIPS.png" width="160">   |
| BSDS100  | B100_58060 | <img src="Result/Figure/B100_58060_Origin.png" width="160"> | <img src="Result/Figure/B100_58060_L1.png" width="160"> | <img src="Result/Figure/B100_58060_L1+LPIPS.png" width="160"> |
| BSDS100  | B100_16077 | <img src="Result/Figure/B100_16077_Origin.png" width="160"> | <img src="Result/Figure/B100_16077_L1.png" width="160"> | <img src="Result/Figure/B100_16077_L1+LPIPS.png" width="160"> |

A scatter plot is used to analyze perceptual quality across the entire validation set:

<img src="Result/Figure/Train.png" width="1080">

This plot visualizes:

- L1-only Model: baseline training
- L1 + LPIPS Model: improved perceptual loss version

The horizontal axis represents SSIM (higher is better), and the vertical axis represents LPIPS (lower is better).
Results show that the LPIPS-augmented model consistently achieves lower LPIPS values while maintaining similar SSIM performance, indicating clearer textures and more perceptually faithful reconstructions.

The following table shows the visual comparison of the four selected images. Each row includes the original image and two reconstructed versions produced by the L1 model and the L1+LPIPS model.

---

## Results Summary

| Metric    | Change                 |
| --------- | ---------------------- |
| **LPIPS** | **+24.12% (improved)** |
| **PSNR**  | −3.40%                 |
| **SSIM**  | −3.58%                 |
These results show that a small drop in pixel metrics leads to a large increase in perceptual similarity.

Compared to the L1-only model, the LPIPS-enhanced model shows:
- Sharper edges
- Clearer fine textures (brick patterns, grain contours, etc.)
- Less over-smoothing
- Better performance on real-world photo datasets

---

## Full Report
The complete IEEE-format report is available in:  
**`/Essay/Report.pdf`**

## References

Richard Zhang et al., The Unreasonable Effectiveness of Deep Features as a Perceptual Metric, CVPR 2018.

Ao Li et al., CRAFT: Exploring frequency-inspired optimization in transformer for efficient SISR, TPAMI 2025.