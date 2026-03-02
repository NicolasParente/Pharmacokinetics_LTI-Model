%PHARMACOKINETICS SIMULATION
syms s ;
syms t ;

disp("CASE 1: instant administration")

disp("1.1: lean patient, high elimination rate constant")
%simulation parameters 
v = 40 ;
k = 5 ;
%TF
G = (1/v)/(s+k) ;
disp("System TF: "+ string(G))
%time constant
tau = 1/k ;
disp("time constant: " + string(tau) + " sec") ;
%impulse response
g = ilaplace(G) ;
disp("impulse response: " + string(g)) ;
figure(1)
fplot(g, [0, 2]), xlabel("time"), ylabel("concentration"), ylim([0,inf]), grid on

disp("1.2: obese patient, high elimination rate constant")
clear v g G tau k;
%Simulation parameters
k = 9 ;
v = 120 ;
%TF
G = (1/v)/(s+k) ;
disp("System TF: " + string(G)) ;
%time constant
tau = 1/k ;
disp("time constant: "+ string(tau)+ " sec") ;
%impulse response
g = ilaplace(G) ;
disp("impulse response: "+ string(g)) ;
figure(2)
fplot(g, [0,1]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on

disp("1.3: lean patient, low elimination rate constant")
clear v g G tau k;
%Simulation parameters
k = 0.09 ;
v = 40 ;
%TF
G = (1/v)/(s+k) ;
disp("System TF: " + string(G)) ;
%time constant
tau = 1/k ;
disp("time constant: "+ string(tau)+ " sec") ;
%impulse response
g = ilaplace(G) ;
disp("impulse response: "+ string(g)) ;
figure(3)
fplot(g, [0,70]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on

disp("1.4: obese patient, low elimination rate constant")
clear v g G tau k;
%Simulation parameters
k = 0.05 ;
v = 120 ;
%TF
G = (1/v)/(s+k) ;
disp("System TF: " + string(G)) ;
%time constant
tau = 1/k ;
disp("time constant: "+ string(tau)+ " sec") ;
%impulse response
g = ilaplace(G) ;
disp("impulse response: "+ string(g)) ;
figure(4)
fplot(g, [0,150]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on


disp("CASE 2: continuous administration")

disp("2.1: lean patient, high elimination rate constant") ;
clear v g G tau k;
v = 40 ;
k = 8 ;
%System TF
G1 = (1/v)/(s*(s+k)) ;
disp("System TF: " + string(G1)) ;
%time constant
tau = 1/k ;
disp("time constant: " + string(tau) + " sec")
%step response
g1 = (1/(v*k))*(1-exp(-k*t));
disp("step response: " + string(g1));
figure(5)
fplot(g1, [0,1.5]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on 

disp("2.2: obese patient, high elimination rate constant") ;
clear v g1 G1 tau k;
v = 120 ;
k = 5 ;
%System TF
G1 = (1/v)/(s*(s+k)) ;
disp("System TF: " + string(G1)) ;
%time constant
tau = 1/k ;
disp("time constant: " + string(tau) + " sec")
%step response
g1 = (1/(v*k))*(1-exp(-k*t));
disp("step response: " + string(g1));
figure(6)
fplot(g1, [0,1.5]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on 

disp("2.3: lean patient, low elimination rate constant") ;
clear v g1 G1 tau k;
v = 40 ;
k = 0.25 ;
%System TF
G1 = (1/v)/(s*(s+k)) ;
disp("System TF: " + string(G1)) ;
%time constant
tau = 1/k ;
disp("time constant: " + string(tau) + " sec")
%step response
g1 = (1/(v*k))*(1-exp(-k*t));
disp("step response: " + string(g1));
figure(7)
fplot(g1, [0,20]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on 

disp("2.4: obese patient, low elimination rate constant") ;
clear v g1 G1 tau k;
v = 120 ;
k = 0.3 ;
%System TF
G1 = (1/v)/(s*(s+k)) ;
disp("System TF: " + string(G1)) ;
%time constant
tau = 1/k ;
disp("time constant: " + string(tau) + " sec")
%step response
g1 = (1/(v*k))*(1-exp(-k*t));
disp("step response: " + string(g1));
figure(8)
fplot(g1, [0,20]), xlabel("time"), ylabel("concentration"), ylim([0, inf]), grid on