# Flip-Chip Packaging Thermal Analysis

This project analyzes the thermal performance of a flip-chip package using **ANSYS Mechanical Workbench 2024 R1**, focusing on how materials, geometry, and convection conditions influence heat dissipation efficiency. The repository includes the full report, simulation project files, and data results.

## Repository Structure
FlipChip_Thermal_Analysis/
│
├── Essay/                 # Full IEEE-format project report (PDF)
│
├── Project/               # ANSYS Workbench simulation files
│
├── Result/                # Excel data, temperature plots, screenshots
│
├── .gitignore
└── README.md

---

## Abstract
This project examines the thermal analysis of a flip-chip package using ANSYS Mechanical Workbench 2024 R1.
The study evaluates how material selection and design parameters—including solder types, underfill, lid materials, thermal interface materials (TIM), and geometric thicknesses—affect heat dissipation.
Results show that the lid plays the dominant role in thermal performance, with convection at the top surface being the primary heat transfer mechanism.
Improving the thermal conductivity of the lid and TIM is essential for enhancing overall thermal performance and reliability of flip-chip packages.

---

## Experiment Setting

# Model Overview
The simulation uses a flip-chip package model consisting of the following layers:

- Lid
- TIM
- Bulk Silicon
- ELK
- USG
- Bumps
- Substrate

Roles of key components:

- Lid: main heat dissipation path through convection, provides mechanical protection
- TIM: improves thermal interface conduction between silicon and lid
- Silicon, ELK, USG: functional and insulating layers of the chip
- Bumps: electrical and mechanical interconnects to substrate

## Parameters Varied
| Parameter              | Default   | Variants                  |
| ---------------------- | --------- | ------------------------- |
| Solder type            | SnCu      | SAC305                    |
| Underfill              | UF1       | UF2                       |
| Lid material           | Copper    | Stainless steel, Aluminum |
| TIM conductivity       | 3.6 W/m·K | 0.1, 0.3, 0.5 W/m·K       |
| Heat power             | 10 W      | 5, 20 W                   |
| Convection coefficient | 100       | 10, 1000                  |
| Radiation emissivity   | 0.2       | 0.4, 0.6                  |
| Lid thickness          | 1.25 mm   | 1.5, 2.0 mm               |
| TIM thickness          | 50 μm     | 75, 100 μm                |
| Substrate thickness    | 0.41 mm   | 0.5, 0.6 mm               |
| Silicon thickness      | 0.7 mm    | 0.5, 0.3 mm               |


## Conclusion
- **Convection is the dominant heat dissipation mechanism**, with radiation negligible.  
- **~98% of heat flows from the chip center to the top lid**, making this the primary thermal path.  
- Materials in the bottom path (Solder, Underfill) have **minimal influence** on overall thermal performance.  
- **Lid and TIM thermal conductivity** have the strongest impact on temperature reduction.  
- Higher **convection coefficient** significantly improves heat dissipation.  
- **Material thickness near the top lid** affects thermal performance more than substrate thickness.  
- **TIM thickness**, despite being small, has the **largest geometric impact** on heat dissipation.

---

## Full Report
The complete IEEE-format report is available in:  
**`/Essay/Report.pdf`**

