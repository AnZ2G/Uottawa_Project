import argparse
import os
import glob
import cv2
import numpy as np
import torch
import lpips
import pandas as pd
from tqdm import tqdm
from skimage.metrics import peak_signal_noise_ratio as compare_psnr
from skimage.metrics import structural_similarity as compare_ssim

# 转换 BGR -> Y 通道
def bgr2ycbcr(img, only_y=True):
    """Convert BGR image to YCbCr format"""
    img = img.astype(np.float32)
    ycbcr = cv2.cvtColor(img, cv2.COLOR_BGR2YCrCb)
    return ycbcr[..., 0] if only_y else ycbcr

# 计算 PSNR
def calculate_psnr(img1, img2):
    return compare_psnr(img1, img2, data_range=255)

# 计算 SSIM
def calculate_ssim(img1, img2):
    return compare_ssim(img1, img2, data_range=255)

def calculate_lpips_psnr_ssim(result_dir, ref_dir, use_gpu=True, suffix='_CRAFT', output_csv='metrics.csv'):
    """
    计算 LPIPS, PSNR_Y, SSIM_Y 并保存到 CSV
    """
    device = torch.device('cuda' if use_gpu and torch.cuda.is_available() else 'cpu')
    loss_fn = lpips.LPIPS(net='vgg', verbose=False).to(device)
    print(loss_fn)
    loss_fn.eval()

    result_paths = sorted(glob.glob(os.path.join(result_dir, f'*{suffix}.*')))
    if not result_paths:
        raise FileNotFoundError(f"No result images found in {result_dir} with suffix {suffix}")

    # 存储数据
    results_list = []
    missing_files = []

    for result_path in tqdm(result_paths, desc='Processing'):
        base_name = os.path.basename(result_path)
        ref_name = base_name.split(suffix)[0].rsplit('.', 1)[0]

        ref_path = None
        for ext in ['png', 'jpg', 'jpeg', 'bmp', 'tif']:
            candidate = os.path.join(ref_dir, f"{ref_name}.{ext}")
            if os.path.exists(candidate):
                ref_path = candidate
                break

        if not ref_path:
            missing_files.append(ref_name)
            print(f"Warning: Missing reference for {ref_name}")
            continue

        try:
            # 读取图像
            img_result = cv2.imread(result_path)
            img_ref = cv2.imread(ref_path)

            if img_result is None or img_ref is None:
                raise ValueError(f"Failed to read images: {result_path} or {ref_path}")

            # 统一尺寸（裁剪到最小公共尺寸）
            h, w = min(img_result.shape[0], img_ref.shape[0]), min(img_result.shape[1], img_ref.shape[1])
            img_result = img_result[:h, :w]
            img_ref = img_ref[:h, :w]

            # 计算 LPIPS
            def process_img(img):
                img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB).astype(np.float32) / 255.0
                img = torch.from_numpy(img).permute(2, 0, 1).unsqueeze(0)
                img = img * 2 - 1
                return img.to(device)

            with torch.no_grad():
                lpips_value = loss_fn(process_img(img_result), process_img(img_ref)).item()

            # 计算 PSNR_Y 和 SSIM_Y
            img_result_y = bgr2ycbcr(img_result)
            img_ref_y = bgr2ycbcr(img_ref)
            psnr_y = calculate_psnr(img_result_y, img_ref_y)
            ssim_y = calculate_ssim(img_result_y, img_ref_y)

            results_list.append({
                'Image': ref_name,
                'LPIPS': lpips_value,
                'PSNR_Y': psnr_y,
                'SSIM_Y': ssim_y
            })

            print(f"{ref_name}: LPIPS={lpips_value:.4f}, PSNR_Y={psnr_y:.4f}, SSIM_Y={ssim_y:.4f}")

        except Exception as e:
            print(f"Error processing {ref_name}: {str(e)}")
            continue

    # 计算均值
    df = pd.DataFrame(results_list)
    if not df.empty:
        avg_lpips = df['LPIPS'].mean()
        avg_psnr_y = df['PSNR_Y'].mean()
        avg_ssim_y = df['SSIM_Y'].mean()

        # 计算归一化不匹配
        df['Mismatch'] = (df['LPIPS'] / avg_lpips) + (avg_psnr_y / df['PSNR_Y']) + (avg_ssim_y / df['SSIM_Y'])

        # 保存 CSV
        df.to_csv(output_csv, index=False)
        print(f"\nResults saved to {output_csv}")
        print(f"\nAverages - LPIPS: {avg_lpips:.4f}, PSNR_Y: {avg_psnr_y:.4f}, SSIM_Y: {avg_ssim_y:.4f}")

        if missing_files:
            print(f"\nWarning: Missing reference files for {len(missing_files)} results:")
            print("\n".join(missing_files[:5]) + ("..." if len(missing_files) > 5 else ""))

    return df

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--result_dir', type=str, required=True)
    parser.add_argument('--ref_dir', type=str, required=True)
    parser.add_argument('--no_gpu', action='store_true')
    parser.add_argument('--suffix', type=str, default='_CRAFT')
    parser.add_argument('--output_csv', type=str, default='metrics.csv')
    args = parser.parse_args()

    calculate_lpips_psnr_ssim(
        result_dir=args.result_dir,
        ref_dir=args.ref_dir,
        use_gpu=not args.no_gpu,
        suffix=args.suffix,
        output_csv=args.output_csv
    )
