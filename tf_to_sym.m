function tfSym = tf_to_sym(sys)
syms s
[num, den] = tfdata(sys, 'v');
numSym = poly2sym(sym(round(num, 3)), s);
denSym = poly2sym(sym(round(den, 3)), s);
tfSym = numSym / denSym;
end