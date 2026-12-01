# Numerical ODE Solvers Using MATLAB

## Overview

This project implements numerical techniques for solving ordinary differential equations (ODEs), including initial-value problems (IVPs) and nonlinear boundary-value problems (BVPs).

The implementations demonstrate numerical integration, iterative root finding and computational mathematics using MATLAB.

## Implemented Methods

- Fourth-Order Runge-Kutta Method (RK4)
- Fourth-Order Adams-Bashforth Method (AB4)
- Shooting Method
- Secant Method

## Project 1: Adams-Bashforth Method

### Problem Statement

Solve the initial-value problem:

$$
\frac{dy}{dt}=-y+e^t
$$

Subject to:

$$
y(0)=1,\qquad 0\leq t\leq1
$$

### Analytical Solution

$$
y(t)=\frac{e^t+e^{-t}}{2}=\cosh(t)
$$

### Numerical Methodology

The classical fourth-order Runge-Kutta method generates the first three solution points.

The remaining solution points are calculated using the fourth-order Adams-Bashforth formula:

$$
y_{n+1}=y_n+\frac{h}{24}
(55f_n-59f_{n-1}+37f_{n-2}-9f_{n-3})
$$

Two step sizes are investigated:

| Parameter | Case 1 | Case 2 |
|---|---:|---:|
| Step size | 0.1 | 0.2 |
| Integration steps | 10 | 5 |
| Final time | 1.0 | 1.0 |

The script prints numerical solution values for both cases.

**Source file:** [Adambashford.m](Adambashford.m)

## Project 2: Shooting Method with RK4

### Problem Statement

Solve the nonlinear boundary-value problem:

$$
\frac{d^2\psi}{dx^2}=\sinh(\psi)
$$

Subject to:

$$
\psi(0)=1,\qquad \psi(2)=0
$$

### Mathematical Formulation

The second-order differential equation is transformed into two coupled first-order equations:

$$
\frac{dy_1}{dx}=y_2
$$

$$
\frac{dy_2}{dx}=\sinh(y_1)
$$

The unknown initial slope is determined iteratively using the shooting method.

### Computational Workflow

1. Select two initial slope guesses.
2. Integrate the coupled ODEs using RK4.
3. Evaluate the terminal boundary residual.
4. Update the initial slope using the secant method.
5. Repeat until the convergence criterion or iteration limit is reached.
6. Reconstruct the numerical solution.

### Solver Configuration

| Parameter | Value |
|---|---:|
| Domain length | 2 |
| Step size | 0.01 |
| Integration steps | 200 |
| Initial slope guess 1 | -0.5 |
| Initial slope guess 2 | -1.5 |
| Residual tolerance | 1e-6 |
| Maximum iterations | 20 |

The script reports the estimated initial slope, iteration count, numerical solution and final boundary residual.

**Source file:** [shootingRK4M.m](shootingRK4M.m)

## Repository Structure

| File | Description |
|---|---|
| Adambashford.m | RK4-initialized Adams-Bashforth solver |
| shootingRK4M.m | Nonlinear BVP solver using shooting, RK4 and secant iteration |
| README.md | Mathematical and technical documentation |

## How to Run

Clone the repository:

```bash
git clone https://github.com/rishabhpahade/Numerical-ODE-solver.git
```

Open MATLAB and navigate to the repository directory.

Run the scripts individually:

```matlab
Adambashford
```

```matlab
shootingRK4M
```

A recent MATLAB version supporting local functions within scripts is recommended.

## Limitations

- The scripts are designed for specific differential equations.
- Automated error analysis and convergence plots are not yet included.
- The shooting method does not explicitly guard against non-finite values or a zero secant denominator.
- Reaching the maximum iteration count does not necessarily indicate convergence.

## Future Improvements

- Compare numerical and analytical solutions.
- Calculate absolute and relative errors.
- Generate convergence and solution plots.
- Develop reusable solver functions.
- Improve numerical stability and error handling.
- Add automated numerical validation tests.

## Skills Demonstrated

- Applied Mathematics
- Numerical Analysis
- MATLAB Programming
- Ordinary Differential Equations
- Scientific Computing
- Numerical Integration
- Iterative Root Finding
- Computational Problem-Solving

## Author

Rishabh Pahade

M.Tech. Aerospace Engineering (Computational Mechanics)

Indian Institute of Technology Kanpur

[GitHub](https://github.com/rishabhpahade) | [LinkedIn](https://linkedin.com/in/rishabhpahade)
