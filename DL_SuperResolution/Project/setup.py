from setuptools import setup, find_packages

setup(
    name="basicsr",
    version="1.4.2",
    packages=find_packages(),
    install_requires=[
        "torch",
        "torchvision",
        "numpy",
        "opencv-python",
        "tqdm",
    ],
)