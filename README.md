# 2D Lid-Driven Cavity (Re = 100) in Ansys Fluent

Steady, laminar flow in a 1 m × 1 m square whose top wall slides at 1 m/s, compared with the benchmark of Ghia et al. (1982).

## Setup
- Ansys 2027 R1 Student: DesignModeler, Meshing, Fluent
- Density 1 kg/m³, viscosity 0.01 Pa·s (Re = 100)
- Coupled pressure-velocity scheme, second-order upwind momentum
- Uniform meshes: 25 × 25, 50 × 50, 100 × 100

## Results
x-velocity on the vertical centerline (errors at Ghia's 17 points, as a fraction of lid speed):
![velocity contour](contour.png)

| Mesh | Minimum u (m/s) | Max error | Mean error |
|---|---|---|---|
| 25 × 25 | -0.208 | 0.0093 | 0.0024 |
| 50 × 50 | -0.213 | 0.0068 | 0.0019 |
| 100 × 100 | -0.214 | 0.0054 | 0.0018 |

The minimum velocity changes by less than 0.3% from 50 × 50 to 100 × 100.

![Mesh study](mesh_study.png)

## Files
- `mesh_study.m`: reads the three exports, prints the errors and plots them
- `centerline_25.xy`, `centerline_50.xy`, `centerline_100.xy`: Fluent exports

## Reference
Ghia, U., Ghia, K. N., & Shin, C. T. (1982). High-Re solutions for incompressible flow using the Navier-Stokes equations and a multigrid method. *Journal of Computational Physics*, 48(3), 387–411. Assistance from AI with concept, analysis and comparison
