% Radial build – magnet region properly cold
clear; clc; close all;

layers = {
    0.015, 100,  0,     'First wall';
    0.60,  30,   3e6,   'Blanket';
    0.40,  25,   0.15e6,'Shield';
    0.10,  5,    0,     'Thermal intercept + gaps';
    0.50,  10,   200,   'Magnet region';
};

q_plasma = 0.3e6;
T_mag    = 20;
h_mag    = 3000;

hvol_b = 2.5e5;  Tcool_b = 620;   % blanket
hvol_s = 8e4;    Tcool_s = 420;   % shield
hvol_i = 5e5;    Tcool_i = 80;    % intercept (LN2 or cold He)

dx = 0.002;
thick = cell2mat(layers(:,1));
k     = cell2mat(layers(:,2));
Qvol  = cell2mat(layers(:,3));
names = layers(:,4);
nl    = numel(thick);

x=0; kk=[]; qq=[]; id=[];
for i=1:nl
    n=max(4,round(thick(i)/dx));
    xi=linspace(0,thick(i),n);
    x=[x, x(end)+xi(2:end)];
    kk=[kk, k(i)*ones(1,n-1)];
    qq=[qq, Qvol(i)*ones(1,n-1)];
    id=[id, i*ones(1,n-1)];
end
N=numel(x);
kk=[kk(1) kk]; qq=[0 qq]; id=[1 id];

A=sparse(N,N); b=zeros(N,1);
for i=2:N-1
    dxm=x(i)-x(i-1); dxp=x(i+1)-x(i);
    km=2/(1/kk(i)+1/kk(i-1));
    kp=2/(1/kk(i)+1/kk(i+1));
    A(i,i-1)=-km/dxm; A(i,i+1)=-kp/dxp;
    A(i,i)=km/dxm+kp/dxp;
    vol=(dxm+dxp)/2;
    Q=qq(i);
    if id(i)==2
        A(i,i)=A(i,i)+hvol_b*vol; b(i)=b(i)+hvol_b*Tcool_b*vol;
    elseif id(i)==3
        A(i,i)=A(i,i)+hvol_s*vol; b(i)=b(i)+hvol_s*Tcool_s*vol;
    elseif id(i)==4
        A(i,i)=A(i,i)+hvol_i*vol; b(i)=b(i)+hvol_i*Tcool_i*vol;
    end
    b(i)=b(i)+Q*vol;
end

A(1,1)=kk(1)/(x(2)-x(1)); A(1,2)=-A(1,1); b(1)=q_plasma;
A(N,N)=kk(N)/(x(N)-x(N-1))+h_mag;
A(N,N-1)=-kk(N)/(x(N)-x(N-1));
b(N)=h_mag*T_mag;

T=A\b;

figure('Position',[100 100 900 480]);
plot(x*100,T,'LineWidth',2); grid on; hold on;
cols=[1 .85 .85; .85 1 .85; .85 .85 1; 1 .95 .8; .8 .9 1];
xpos=0;
for i=1:nl
    rectangle('Position',[xpos*100,0,thick(i)*100,max(T)*1.08],...
              'FaceColor',cols(i,:),'EdgeColor','none','FaceAlpha',0.3);
    text((xpos+thick(i)/2)*100,max(T)*0.92,names{i},...
         'HorizontalAlignment','center','FontSize',8);
    xpos=xpos+thick(i);
end
xlabel('Distance from plasma face [cm]');
ylabel('Temperature [K]');
title('Radial build with thermal intercept before magnets');
xlim([0 x(end)*100]); ylim([0 max(T)*1.05]);

fprintf('First wall          : %.0f K\n',T(1));
fprintf('Blanket mean        : %.0f K\n',mean(T(id==2)));
fprintf('Start of magnet reg : %.1f K\n',T(find(id==5,1)));
fprintf('Magnet max          : %.1f K\n',max(T(id==5)));