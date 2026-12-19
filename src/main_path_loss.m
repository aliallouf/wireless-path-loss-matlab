clear, clf
fc=1.5e9;
d0=100;
 
distance=[1:20:1000];
Gt=[1 1 0.5]; 
Gr=[1 0.5 0.5]; 

Exp=[2 3 6];

for k=1:3
y_Free(k,:)=PL_free(fc,distance,Gt(k),Gr(k));
y_logdist(k,:)=PL_logdist_or_norm(fc,distance,d0,Exp(k));   % Gt*Gr=1  , n = 2, 3 , 6 
end

subplot(211)
semilogx(distance,y_Free(1,:),'k-o', distance,y_Free(2,:),'k-^', distance,y_Free(3,:),'k-s')
axis([1 1000 40 110])
grid on
title(['Free Path-loss Model, f_c=',num2str(fc/1e6),'MHz'])
xlabel('Distance[m]')
ylabel('Path loss[dB]')
legend('G_t=1, G_r=1','G_t=1, G_r=0.5','G_t=0.5, G_r=0.5',1)
 
 
subplot(212)
semilogx(distance,y_logdist(1,:),'k-o', distance,y_logdist(2,:),'k-^',distance,y_logdist(3,:),'k-s')
grid on
axis([1 1000 40 110])
title(['Log-distance Path-loss Model, f_c=',num2str(fc/1e6),'MHz'])
xlabel('Distance[m]')
ylabel('Path loss[dB]'),
legend('n=2','n=3','n=6',2)
