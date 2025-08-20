// Stress and Strain Rate Calculation (Time in Seconds)

// Given parameters
E = 200000; // Young's modulus in MPa

// Time vector: 0 to 10 seconds, step of 0.1 second
t = 0:0.1:10;

// Strain function
epsilon = 0.001 * t.^2 + 0.01 * t;

// Strain rate (derivative)
epsilon_dot = 0.002 * t + 0.01;

// Stress calculation
sigma = E * epsilon;

// Plotting
scf(0);
subplot(3,1,1)
plot(t, epsilon)
xlabel('Time (s)')
ylabel('Strain')
title('Strain vs Time')

subplot(3,1,2)
plot(t, epsilon_dot)
xlabel('Time (s)')
ylabel('Strain Rate')
title('Strain Rate vs Time')

subplot(3,1,3)
plot(t, sigma)
xlabel('Time (s)')
ylabel('Stress (MPa)')
title('Stress vs Time')

// Calculate and display values at t = 5 seconds
t_sample = 5;
epsilon_sample = 0.001 * t_sample^2 + 0.01 * t_sample;
epsilon_dot_sample = 0.002 * t_sample + 0.01;
sigma_sample = E * epsilon_sample;

disp("At t = 5 seconds:")
disp("Strain = " + string(epsilon_sample))
disp("Strain rate = " + string(epsilon_dot_sample) + " per second")
disp("Stress = " + string(sigma_sample) + " MPa")
