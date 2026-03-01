# Pharmacokinetics_LTI-Model
An application of control systems theory in the pharmacological field

## Abstract
The project analyzes the dynamics of the concentration of a generic drug in the blood, by using the fundamentals of LTI first-order systems. It consists of a MATLAB program that simulates how the patient's weight (volume of distribution) and liver efficiency (elimination rate constant) influence the drug absorption 

## Mathematical Model 
The time-domain equation on which the model relies is 

$$\frac{dC(t)}{dt} = -KC(t) + \frac{1}{v}u(t) $$

Applying the Laplace transform yields the following transfer function

$$ G(s) = \frac{1/v}{s+k}$$

WWhere $C(t)$ represents the drug concentration (in mg/L or µg/L), $k$ is the elimination rate constant, and $v$ is the body volume.. The system has a single negative pole located in $s = -k $, therefore it is asymptotically stable. The speed at which the system reaches its steady-state value is given by the time constant $\tau = \frac{1}{k} $
