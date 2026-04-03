# BM-SG Program: Bautista-Motivic Spectral Gap

**Author:** Brayan Bautista Sánchez  
**Institution:** GAEC Lab, Tecnológico de Estudios Superiores de Valle de Bravo (TESVB), Mexico.  
**Date:** Spring 2026  

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.XXXXXXX.svg)](https://doi.org/10.5281/zenodo.XXXXXXX) 
*(Note: DOI link will be updated upon final Zenodo release).*

## Overview
This repository contains the formal verification (Lean 4) and numerical analysis (Python) scripts backing the **Bautista-Motivic Spectral Gap (BM-SG) Program**. The BM-SG program is a four-paper framework that conditionally approaches the Riemann Hypothesis (for $T \ge 10$) via a Tannakian collapse mechanism using the Connes scaling operator $H_M$ and the Guth-Maynard zero-density estimate.

### The Four Papers:
* **P1:** Tannakian Quantization, the Connes Operator, and a Conditional Approach to the Riemann Hypothesis.
* **P2:** Toward the Density Hypothesis — Arithmetic Reduction, the Variance Barrier, and Nilpotent Large Value Estimates.
* **P3:** BM-Decomp — Modular Identification $H_M = -\log \Delta$.
* **P4:** Semisimplicity of $\mathcal{MM}(\mathbb{F}_1)$ via Cohomological Collapse.

## Repository Structure

The repository is divided into two main environments:

### 1. `/Lean4_Formalization/`
Contains the strict logical formalization of the core theorems.
* `BmSg_L1_Rigidity.lean`: Formalizes the Tannakian collapse and the Guth-Maynard exponent ($\sigma > 17/30$).
* `BmSg_L3_P3C.lean`: The foundational proof of $H_M = -\log \Delta$ via KMS thermodynamic normalization and the Schur Lemma (0 mathematical sorrys).
* `P2C_Obstruction.lean`: Formalizes the Parity Paradox and the strict $O(N)$ $L^2$-variance barrier.
* `P2C_Resolution.lean`: Formulates the threshold correction ($DM/V$) and the Nilpotent Large Value Estimate framework.
* `lakefile.lean`: Configuration file for compilation.

### 2. `/Python_Numerical_Verification/`
Contains the high-precision numerical evidence supporting the algebraic claims.
* **`/P2_Density_Hypothesis/`**
  * `p2c_adelic_attack.py`: Verifies the Beurling-Selberg majorant, $p$-adic densities, and the continuous $L^2$ concentration barrier.
* **`/P3_BM_Decomp/`**
  * `p3c_numerical.py`: Validates the algebraic generator properties and verifies the KMS scaling to machine precision ($< 10^{-15}$).
* **`/P4_Semisimplicity/`**
  * `p4_ext1_zero.py`: Numerically validates the Connes-Kadison argument, establishing $\text{Ext}^1 = 0$ cohomological collapse.
  * `p4d_analysis.py`: Verifies the Spectral Comparison Lemma base cases for $N \le 12$.
  * `p4d_scl_r1_algebraic.py` & `p4d_phi_m_ext_takesaki.py`: Auxiliary scripts for structural verification.

## How to Run

### Lean 4 (Formal Verification)
Ensure you have [Lean 4 and Lake](https://leanprover.github.io/lean4/doc/setup.html) installed.
Navigate to the `Lean4_Formalization` directory and run:
```bash
lake build