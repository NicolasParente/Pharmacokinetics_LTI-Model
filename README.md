# Pharmacokinetics_LTI-Model
An application of control systems theory in the pharmacological field.

## Abstract
The project analyzes the dynamics of the concentration of a generic drug in the blood, by using the fundamentals of LTI first-order systems. It consists of a MATLAB program that simulates how the patient's weight (volume of distribution) and liver efficiency (elimination rate constant) influence the drug absorption.

## Mathematical Model 
The time-domain equation on which the model relies is 

$$\frac{dC(t)}{dt} = -kC(t) + \frac{1}{v}u(t) $$

Applying the Laplace transform yields the following transfer function

$$ G(s) = \frac{1/v}{s+k}$$

Where $C(t)$ represents the drug concentration (in mg/L or µg/L), $k$ is the elimination rate constant, and $v$ is the body volume. The system has a single negative pole located in $s = -k $, therefore it is asymptotically stable. The speed at which the system reaches its steady-state value is given by the time constant $\tau = \frac{1}{k} $ 

## Simulations
The MATLAB script is divided into two different parts:
- Case 1: it emphasizes the behavior of a bolus administration (such as a single pill), thus analyzing the impulse response of the first-order system
- Case 2: it focuses on the behavior of a continuous administration (such as intravenous infusion), thus analyzing the step response of the first-order system

Both cases are divided into four subcases focusing on
- lean patient with a high elimination rate constant
- obese patient with a high elimination rate constant
- lean patient with a low elimination rate constant
- obese patient with a low elimination rate constant

## Results and Discussion

The analysis of the simulations highlights the physical and pharmacological behaviors of the system:

### 1. Bolus Administration (Impulse Response)
With a bolus administration, the drug is completely cleared from the body after approximately five times the time constant ($5\tau$). This behavior is consistent across every subcase. The main differences consist of the time required for elimination (which is longer for low elimination rate constants) and the initial peak concentration (which is lower for obese patients due to a larger volume of distribution).

<img width="631" height="400" alt="Figure_1" src="https://github.com/user-attachments/assets/e06e30e0-66dd-4ab4-88f4-84f2c69f8a89" />

### 2. Continuous Administration (Step Response)
With a continuous administration, the drug concentration reaches its steady-state value after approximately $5\tau$. This steady-state concentration is equal to the static gain of the system, $\mu = \frac{1}{vk}$. Similarly to the previous case, the transient duration depends on the elimination rate constant ($k$), while the final steady-state value depends on both the body volume ($v$) and the elimination rate ($k$).

<img width="631" height="400" alt="Figure_5" src="https://github.com/user-attachments/assets/dad57f29-eb01-4227-8e3d-fbb60e79e98f" />

## How to Run
To run the simulation locally:
1. Download the `PK_simulation.m` file.
2. Open the script in MATLAB.
3. Run the code. The program will automatically generate a plot for each subcase.
