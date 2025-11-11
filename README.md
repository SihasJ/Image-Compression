# Image Compression

This project contains MATLAB implementations for image compression and edge detection using matrix manipulation techniques. The project demonstrates how linear algebra operations, particularly Singular Value Decomposition (SVD), can be used to compress images while maintaining visual quality, and how matrix thresholding can be applied for edge detection.

## Table of Contents

- [Overview](#overview)
- [Project Structure](#project-structure)
- [Compression Components](#compression-components)
  - [1. SVD-Based Image Compression](#1-svd-based-image-compression)
  - [2. Edge Detection via Matrix Thresholding](#2-edge-detection-via-matrix-thresholding)
- [Usage](#usage)
  - [Prerequisites](#prerequisites)
  - [Getting Started](#getting-started)
  - [Available Scripts](#available-scripts)
- [Key Results](#key-results)
- [Technical Details](#technical-details)

## Overview

The project implements two main matrix manipulation techniques:

- **SVD-based compression**: Reduces image storage requirements by approximating the original image matrix using a low-rank representation
- **Edge detection**: Identifies edges in images using Gaussian-based matrix operations and thresholding

Both techniques leverage fundamental linear algebra operations to process and analyze digital images efficiently.

## Project Structure

```
Image-Compression/
├── svd_compress.m    # SVD-based image compression with rank reduction
├── edge_detect.m     # Edge detection using matrix thresholding
└── README.md         # This file
```

## Compression Components

<a id="1-svd-based-image-compression"></a>
### 1. SVD-Based Image Compression (`svd_compress.m`)

Implements image compression using Singular Value Decomposition (SVD) to reduce storage requirements while maintaining visual quality.

**Key Features:**
- Decomposes the image matrix using SVD: $M = U \Sigma V^T$
- Reconstructs compressed images using reduced-rank approximations
- Compares compression at multiple rank values: $r \in \{1, 3, 5, 10, 20, 50, 100, 125\}$
- Calculates and displays storage requirements for each compression level

**Mathematical Model:**

The original image matrix $M$ (of dimensions $p \times q$) is decomposed as:
$$M = U \Sigma V^T$$

where:
- $U$ is a $p \times p$ orthogonal matrix containing left singular vectors
- $\Sigma$ (denoted as $S$ in code) is a $p \times q$ diagonal matrix with singular values in descending order
- $V$ is a $q \times q$ orthogonal matrix containing right singular vectors

For compression, we use a rank-$r$ approximation:
$$M_r = U_r \Sigma_r V_r^T$$

where:
- $U_r$ contains the first $r$ columns of $U$: $U_r = U(:, 1:r)$
- $\Sigma_r$ contains the top-left $r \times r$ block of $\Sigma$: $\Sigma_r = \Sigma(1:r, 1:r)$
- $V_r$ contains the first $r$ columns of $V$: $V_r = V(:, 1:r)$

**Storage Reduction:**

The original matrix $M$ requires $p \times q$ elements for storage.

The compressed representation requires:
- $U_r$: $p \times r$ elements
- $\Sigma_r$: $r \times r$ elements (diagonal, but stored as full matrix)
- $V_r$: $q \times r$ elements

**Total compressed storage:** $pr + r^2 + qr = r(p + q + r)$ elements

**Compression ratio:** $\frac{r(p + q + r)}{pq}$

For typical images where $r \ll \min(p, q)$, this provides significant storage savings.

**Output:** A 2×4 subplot grid showing the reconstructed image at different rank values, with each subplot displaying the rank $r$ and the total storage size in bytes.

<a id="2-edge-detection-via-matrix-thresholding"></a>
### 2. Edge Detection via Matrix Thresholding (`edge_detect.m`)

Implements edge detection by creating a Gaussian-based matrix and applying thresholding operations to identify edges.

**Key Features:**
- Generates a matrix using Gaussian and distance-based functions
- Applies binary thresholding at multiple threshold values
- Visualizes edge detection results across different sensitivity levels

**Mathematical Model:**

The edge detection matrix $N$ is computed as:
$$N(x,y) = 255 \cdot \exp\left(-\frac{(x-a)^2 + (y-b)^2}{2\sigma^2}\right) \cdot \frac{\sqrt{(a-x)^2 + (b-y)^2}}{\sigma^2}$$

where:
- $(a, b) = (10, 10)$ is the center point of the Gaussian
- $\sigma = 3$ is the standard deviation controlling the spread
- The exponential term creates a Gaussian falloff
- The distance term $\frac{\sqrt{(a-x)^2 + (b-y)^2}}{\sigma^2}$ enhances edge detection

**Thresholding Operation:**

Binary thresholding is applied to convert the continuous matrix values to a binary edge map:
$$E(x,y) = \begin{cases}
255 & \text{if } N(x,y) \geq T \\
0 & \text{if } N(x,y) < T
\end{cases}$$

where $T$ is the threshold value.

**Output:** A 2×4 subplot grid showing edge detection results at different threshold values: $T \in \{0, 10, 20, 30, 40, 45, 50, 52\}$, demonstrating how threshold selection affects edge sensitivity.

## Usage

### Prerequisites

- MATLAB R2018b or later
- Image Processing Toolbox (for `imread` and `imshow` functions)
- An image file named `portico.png` in the same directory (for `svd_compress.m`)

### Getting Started

1. Clone or download this repository
2. Ensure `portico.png` is in the Image-Compression directory (for SVD compression)
3. Open MATLAB and navigate to the project directory
4. Run any of the scripts listed below

### Available Scripts

**SVD-Based Image Compression**
```matlab
run('svd_compress.m')
```
Performs SVD decomposition on an image and reconstructs it at various compression levels, displaying storage requirements for each rank approximation.

**Edge Detection via Matrix Thresholding**
```matlab
run('edge_detect.m')
```
Generates an edge detection matrix using Gaussian functions and applies binary thresholding at multiple threshold values to identify edges.

## Key Results

The SVD compression analysis (`svd_compress.m`) demonstrates:

1. **Rank-Energy Tradeoff**: Lower rank values provide higher compression but may lose fine details
2. **Storage Efficiency**: Significant storage reduction is possible with minimal visual quality loss at moderate ranks
3. **Singular Value Distribution**: Most image information is contained in the first few singular values, enabling effective low-rank approximation

The edge detection analysis (`edge_detect.m`) reveals:

1. **Threshold Sensitivity**: Lower thresholds detect more edges (including noise), while higher thresholds focus on stronger edges
2. **Gaussian-Based Detection**: The combination of Gaussian falloff and distance weighting creates effective edge enhancement
3. **Binary Classification**: Thresholding converts continuous edge strength values into discrete edge/non-edge classifications

## Technical Details

### SVD Compression Algorithm

The compression process follows these steps:

1. **Image Loading**: Load the image as a grayscale matrix $M \in \mathbb{R}^{p \times q}$
2. **Decomposition**: Compute SVD: $[U, S, V] = \text{svd}(M)$
3. **Rank Selection**: Choose compression rank $r$ (typically $r \ll \min(p, q)$)
4. **Matrix Truncation**: 
   - $U_r = U(:, 1:r)$
   - $S_r = S(1:r, 1:r)$
   - $V_r = V(:, 1:r)$
5. **Reconstruction**: $M_r = U_r S_r V_r^T$
6. **Storage Calculation**: Compute total bytes for $U_r$, $S_r$, and $V_r$

**Eckart-Young-Mirsky Theorem**: The rank-$r$ SVD approximation $M_r$ is the best rank-$r$ approximation of $M$ in the Frobenius norm sense, minimizing $\|M - M_r\|_F$.

### Edge Detection Algorithm

The edge detection process involves:

1. **Grid Generation**: Create coordinate matrices using `meshgrid(1:sizeN, 1:sizeN)`
2. **Matrix Construction**: Compute $N(x,y)$ using element-wise operations on the coordinate grids
3. **Thresholding**: Apply binary threshold $T$ to create edge map $E$
4. **Visualization**: Display the binary edge map as a grayscale image

**Matrix Operations Used:**
- Element-wise exponentiation: `.^`
- Element-wise multiplication: `.*`
- Element-wise division: `./`
- Logical indexing for thresholding: `N(N >= T) = 255`

## Skills Demonstrated

- **Data Compression & Storage Optimization**: Applying SVD to obtain low-rank approximations highlights strategies for shrinking large datasets while preserving key features.
- **Image-Based Analysis**: Binary thresholding showcases how to extract meaningful patterns from noisy images for inspection or monitoring tasks.
- **Numerical Linear Algebra**: Working with matrix decompositions, truncation strategies, and reconstruction accuracy illustrates comfort with the core tools of matrix-based modelling.
- **Parameter Sensitivity & Tuning**: Varying ranks and thresholds reflects a structured approach to balancing fidelity, performance, and complexity.
- **Visualization & Communication**: Building comparative subplot layouts demonstrates the ability to present experimental findings clearly and concisely.

## Notes

- The SVD compression script requires an image file `portico.png` in the same directory
- Compression quality depends on the image content; images with smooth regions compress better than highly textured images
- The edge detection parameters ($a$, $b$, $\sigma$) can be adjusted to focus on different regions or edge scales
- Threshold selection in edge detection is application-dependent; lower thresholds preserve more detail but may include noise
- For color images, SVD compression can be applied to each color channel separately

## Future Improvements

Potential areas for future development:

- Adaptive rank selection based on desired compression ratio or quality metric
- Color image compression with channel correlation analysis
- Progressive compression visualization showing quality vs. storage tradeoffs
- Advanced edge detection algorithms (Canny, Sobel, Laplacian of Gaussian)
- Compression quality metrics (PSNR, SSIM) for quantitative analysis
- Batch processing capabilities for multiple images
- Interactive parameter tuning interface
- Comparison with other compression methods (JPEG, wavelet transforms)
