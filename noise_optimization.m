clear;
close all;
clc;

set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultTextInterpreter','latex');
set(groot,'defaultAxesXGrid','on');
set(groot,'defaultAxesYGrid','on');
set(groot,'defaultAxesFontSize',16);

get(0,'Factory');
set(0,'defaultfigurecolor',[1 1 1]);



%% Transistor
% example fill in with our real values:
%NMOS1:W1_tot = 80.00um L1 = 1.00um IDS1 = 0.01mA VDS1 = 0.90V
%gm1 = 2.0e-3;
%rds1 = 23885929.34;
%cgs1 = 111.69e-15;
%cgb1 = 160.82e-15;
%cgd1 = 26.40e-15;
%%cds1 = 45.47f
%cdb1 = 77.36f
%vgs1 = 0.37
%Gain1 = 5413.14
%gm_id1 = 22.66
%Ft1 = 120.67 MHz

%% Values

% Source
Rs = 5e3; %ohm

% Feedback;
R1 = 1e3;
R2 = R1*24;
Rf = R1 * R2 / (R1 + R2);

%Design independent parameters
k = 1.38e-23;
T = 300;
lambda = 2/3;
ks = 2/3;
q = 1.6e-19;

%Gain
Av = 1 + R2/R1;

%% Noise calculation


Vn_rs = 4*k*T*Rs;
Vn_r1r2 = 4*k*T*Rf;
%strong = ((8*k*T*lambda)/gm);

Vn_rs_amp = sqrt(Vn_rs);
Vn_r1r2_amp = sqrt(Vn_r1r2);


%Bandwidth of interest
Fmin = 100;
Fmax = 20e6;
Fstep = 10;

% Frequencies
f = logspace(log10(Fmin), log10(Fmax), 40);
W = 2*pi*f;
N = length(f);

S = zeros(N,1);
S_O = zeros(N,1);
S_I = zeros(N,1);

S_MOS = zeros(N,1);
S_MOS_I = zeros(N,1);
S_MOS_O = zeros(N,1);

S_Rs = zeros(N,1);
S_Rs_I = zeros(N,1);
S_Rs_O = zeros(N,1);

S_Rf = zeros(N,1);
S_Rf_I = zeros(N,1);
S_Rf_O = zeros(N,1);

for i=1:N,
    % Total Spectral noise power density (V^2/Hz)
    %S(i) = Vn_rs + vn_r1r2 + strong * (1+Fc/f(i)) * (1+W(i)^2*C^2 * (R_s + R_1*R_2)^2);
    S_I(i) = sqrt(S(i));
    S_O(i) = S(i)*(Av)^2;

    % Spectral noise power density input MOS (A^2/Hz)
    % S_MOS(i) = 8*k*T*lambda/(gm)*(1+Fc/f(i))*((1/Rs + 1/Rf)^2 + W(i)^2*(Cs + C)^2 );
    % S_MOS_I(i)=sqrt(S_MOS(i));
    % S_MOS_O(i)=S_MOS(i)*(Av)^2;

    %Spectral noise current of source resistance
    S_Rs(i) = 4*k*T*Rs;
    S_Rs_I(i)= sqrt(S_Rs(i));
    S_Rs_O(i) = S_Rs(i)*(Av)^2;

   %Spectral noise current of source resistance
    S_Rf( i) = 4*k*T*Rf;
    S_Rf_I(i)=sqrt(S_Rf(i));
    S_Rf_O(i)=S_Rf(i)*(Av)^2;
end

Integrated_noise = trapz(f,S_O);
Integrated_noise_voltage_rms = sqrt(Integrated_noise);
Integrated_noise_average = sqrt((Integrated_noise)/(Fmax-Fmin));
%RS
Integrated_noise_Rs_2 = trapz(f,S_Rs_O);
Integrated_noise_Rs_voltage = (Integrated_noise_Rs_2);
Integrated_noise_Rs_average = sqrt((Integrated_noise_Rs_2)/(Fmax-Fmin));

%RF
Integrated_noise_Rf_2 = trapz(f,S_Rf_O);
Integrated_noise_Rf_voltage = (Integrated_noise_Rf_2);
Integrated_noise_Rf_average = sqrt((Integrated_noise_Rf_2)/(Fmax-Fmin));
Integrated_noise_input_rms = trapz(f, S);


fprintf('*******************************************************\n')
fprintf('Vn_rs = %4.2e V^2/Hz | sqrt(Vn_rs) = %4.2e V/sqrt(Hz) \n', Vn_rs, Vn_rs_amp);
fprintf('Vn_r1r2 = %4.2e V^2/Hz | sqrt(Vn_r1r2) = %4.2e V/sqrt(Hz) \n', Vn_r1r2, Vn_r1r2_amp);
fprintf('*******************************************************\n')
fprintf('Output Noise summary over bandwidth: %4.2e to %4.2e\n', Fmin, Fmax)
fprintf('Total output noise square = %4.2e V^2 \n', Integrated_noise)
fprintf('Total output integrated noise = %4.2e V \n', Integrated_noise_voltage_rms)
fprintf('Total Average output noise = %4.2e V/sqrt(Hz) \n', Integrated_noise_average)
fprintf('Input-referred noise: %.5e V^2\n',Integrated_noise_input_rms);
% fprintf('Contributions:\n')
% fprintf('MOS: %4.2e  %4.1f%%\n', Integrated_noise_MOS_voltage, (Integrated_noise_MOS_2/Integrated_noise_2*100) )
fprintf('RS: %4.2e  %4.1f%%\n', Integrated_noise_Rs_voltage, (Integrated_noise_Rs_2/Integrated_noise*100) )
fprintf('RF: %4.2e  %4.1f%%\n', Integrated_noise_Rf_voltage, (Integrated_noise_Rf_2/Integrated_noise*100) )
fprintf('*******************************************************\n')
