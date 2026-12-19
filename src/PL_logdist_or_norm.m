function PL=PL_logdist_or_norm(fc,d,d0,n)
lamda=3e8/fc; 
PL= -20*log10(lamda/(4*pi*d0))+10*n*log10(d/d0); % Eq.(1.4)
end
