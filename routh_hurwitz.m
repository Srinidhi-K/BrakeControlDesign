function [M,L,sol] = routh_hurwitz(denCoeffsNormalised, controllerType)
% [M,L,sol] = routh_hurwitz(P,par)
% This function gives the Routh's array from a numerical or symbolic polynomial and
% includes two special cases: (1) the first element of the row is zero; (b) a row of zeros.
%
% 
% denCoeffsNormalised     Numerical or symbolic array of coeficients. In the case of symbolic variables it is necesarry to define them as: syms a b c ...
% M     Routh's array without any simplification (e.g., with epsilon notation)
% L     First column of Routh's array with simplification (e.g., using the limit when epsilon tends to zero)
% sol   Stability condition
%
% Examples:
% [M,L,sol] = routh_hurwitz([1 0 2 3 4])
% syms k; [M,L,sol] = routh_hurwitz([1 k 1 1])
% [M,L,sol] = routh_hurwitz([1 -3 -15 -9 -58 12 72])
% syms Kp Ki; [M,L,sol] = routh_hurwitz([1 4 5 2+2*Kp 2*Ki])
% syms K; [M,L,sol] = routh_hurwitz([1 10 35 50+K 24-2*K])
% syms K; [M, L,sol] = routh_hurwitz([1 18 77 K])
%
% Recursos para el libro en espa�ol "Sistemas Din�micos en Contexto"
% Universidad EAFIT
% Medell�n, Antioquia, Colombia
% Carlos Mario V�lez S.
% https://siscontexto.blogspot.com/
zero_min = 10^(-10); % Value that is considered equal to zero
n = length(denCoeffsNormalised);
type = class(denCoeffsNormalised);
while denCoeffsNormalised(n) == 0 % Remove the zeros to the right of the polynomial
    denCoeffsNormalised = denCoeffsNormalised(1:n-1);
    n = length(denCoeffsNormalised);
end
denCoeffsNormalised = sym(denCoeffsNormalised);
syms epsilon

ncol = ceil(n/2);
M = sym(zeros(n,ncol));
if n/2 ~= floor(n/2)
    P2 = [denCoeffsNormalised 0];
else
    P2 = denCoeffsNormalised;
end
k = 1;
for j = 1:ncol
    for i = 1:2
        M(i,j) = P2(k);
        k = k+1;
    end
end

for i = 3:n
    if isempty(symvar(M(i-1,1))) == 1 % There is a special case only if the first element is not a symbolic term
        if isempty(symvar(M(i-1,:))) == 1 % Special cases when all values are numbers
            if abs(double(M(i-1,1))) < zero_min && sum(abs(double(M(i-1,2:ncol)))) > zero_min % Special case when only the first element of the row iz zero
                M(i-1,1) = epsilon;
            elseif sum(abs(double(M(i-1,1:ncol)))) < zero_min % Special case of a row of zeros
                disp(['Row of zeros: ' num2str(i-1) '. Order of auxiliar polynomial: ' num2str(n-i+2) ]);
                for j = 1:ncol
                    M(i-1,j) = M(i-2,j)*( n-(i-2)-2*(j-1) );
                end
            end
        elseif double(M(i-1,1)) < zero_min % Special case when the first element in the row is zero and some other elements are not.
            M(i-1,1) = epsilon;
        end
    end
    for j = 1:ncol-1
        M(i,j) = vpa(det([M(i-2,1) M(i-2,j+1);M(i-1,1) M(i-1,j+1)])/(-M(i-1,1)), 4);
    end
end
M1 = limit(M, epsilon,0,'right'); 
L = simplify(M1(:,1));
L = vpa(L, 4);

syms Kp Ki;
% Solution of inequalities in the case of polynomials with symbolic terms
if strcmp(type,'sym')
    if controllerType == "P"
        sol = solve([L'>0, denCoeffsNormalised>0, Kp>0],'Real',1,'ReturnConditions',1);
    else
        sol = solve([L'>0, denCoeffsNormalised>0, Kp>0, Ki>0],'Real',1,'ReturnConditions',1);
    end
elseif any(L<0)
    sol ='Unstable';
else
    sol = 'Stable';
end
