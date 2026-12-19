function PL=PL_free(fc,d,Gt,Gr)
 
lamda = 3e8/fc; 
tmp = (lamda^2.*Gt.*Gr./ ((4*pi * d).^2))
PL = -10*log10(tmp);         % Eq.(1.2)/(1.3)
end 
 

