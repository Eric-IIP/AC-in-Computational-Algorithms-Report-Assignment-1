figure(2);
clf;

t = linspace(0, 12*%pi, 3000);
r = exp(-0.05*t) .* (1 + 0.3*sin(5*t)); 

polarplot(t, r);
