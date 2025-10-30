
figure(1); //set figure window 
clf; //clear figure window
 
a = 1;
b = 1;

//buterfly curve
t = linspace(0, 12*%pi, 1000);  
x = sin(t).*(exp(cos(t)) - 2*cos(4*t) - sin(t/12).^5);
y = cos(t).*(exp(cos(t)) - 2*cos(4*t) - sin(t/12).^5);


plot(x,y);
