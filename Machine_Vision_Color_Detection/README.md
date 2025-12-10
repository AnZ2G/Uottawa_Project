# Machine Vision Color Detection

This repository implements a complete machine vision pipeline for automated color-based object detection and localization using **MATLAB**.
The project simulates an industrial scenario in which a robotic arm must sort plastic bottle caps based on color and position.
The repository includes the full report, MATLAB project files, and an additional seminar research project on lane detection.

## Repository Structure
Machine_Vision_Color_Detection/
│
├── Essay/
│   └── Full project report for the bottle-cap sorting system (PDF)
│
├── Project/
│   └── MATLAB implementation: image processing pipeline, detection algorithm, .dat output generator
│
├── Seminar/
│   └── Team research project on Lane Detection (slides, report)
│
├── .gitignore
└── README.md



## Overview
This project presents a complete “black box” solution that transforms a raw RGB image from an overhead camera into an output descriptor used for robotic picking.
The system detects all fully visible bottle caps, classifies their colors into seven categories, and computes their physical (X, Y) coordinates in millimeters using a visible reference frame and a 100 mm calibration grid embedded in the scene.

The approach integrates color segmentation, morphological filtering, circle detection, and coordinate transformation derived from the known reference markers. The resulting .dat file provides essential information for a robotic arm to execute the sorting procedure.


## Project Goal

### AUTOMATED PARTS SORTING WITH VISUAL FEEDBACK
Design an image-based sensing module that:

- Loads a single RGB .jpg input image captured from a vertically mounted 2 MP camera (Emeet C950, 1920×1080).
- Detects all fully visible bottle caps placed randomly on a horizontal surface.
- Classifies each cap into one of seven color categories.
- Estimates real-world coordinates (X, Y) in millimeters, aligned with a physical reference frame (red–green–blue markers).
- Outputs a structured .dat file containing all descriptors required for robotic sorting.

The design and algorithmic choices inside the “black box” are entirely ours—no prior machine-vision assumptions are provided by the customer.

## Experiment Setting

### Input Setup
- Overhead RGB camera, no calibration
- Circular bottle caps of various colors
- A visible grid of straight lines spaced 100 mm apart
- A reference frame formed by three small colored dots:
- 1.Red = (0,0)
- 2.Red → Blue direction = X axis
- 3.Red → Green direction = Y axis

### Required Output
Your function must extract:
- Total number of fully visible caps
- Color class of each cap
- Centroid position (X, Y) in mm relative to the red marker
- All results stored in an ASCII .dat file for the robot controller

## MATLAB Engineering Components

### 1. calibration.m — Image Correction Script

This script corrects geometric distortion and aligns the images based on background grid lines and the RGB reference markers.

Input:
- im1.jpg (reference background image)
- im2.jpg … im9.jpg (images to be calibrated)

Output:
- cali_im1.jpg, cali_im2.jpg, …

Purpose:

- Normalize rotation
- Align perspective
- Improve grid detection consistency
- Enhance accuracy of pixel-to-mm transformation

### 2. extract.m — Main Extraction Pipeline

This function performs the full processing pipeline on a calibrated image:

- Bottle cap detection (Hough circle, morphology)
- Color segmentation (seven classes)
- Marker detection (red/green/blue)
- Grid-based scale estimation (100 mm spacing)
- Pixel-to-millimeter coordinate transformation
- Visualization overlay generation

### 3. obj_extract.m — Required Output File Generator
Generates a .dat file containing:
<number_of_caps>
<color_class_1> <X_mm_1> <Y_mm_1>
<color_class_2> <X_mm_2> <Y_mm_2>
...
This file satisfies the robotic controller’s specification and serves as the final deliverable of the “black box” solution.

## Result Demonstration

Process Flowchart：

<img src="Project/Figure/flow.png" width="1080">

Original Image Example：

<img src="Project/Figure/im2.jpg" width="1080">

Processed Result：

<img src="Project/Figure/processed_im2.png" width="1080">

## Additional Content: Lane Detection Seminar
The Seminar/ directory contains your team project on Lane Detection, including:
Classical vs. ML-based lane detection techniques
Hough-line detection
Bird’s-eye view transformation
This research component is independent but demonstrates familiarity with broader computer vision tasks.

---


