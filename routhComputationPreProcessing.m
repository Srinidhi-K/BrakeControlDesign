function denCoeffsNormalised = routhComputationPreProcessing(cltf)
syms s
[~, closedLoopDen] = numden(simplify(cltf));
coefficients = coeffs(closedLoopDen, s, 'All');
closedLoopDen = closedLoopDen / coefficients(1);   % Normalising the coefficients
denCoeffsNormalised = coeffs(closedLoopDen, s, 'All');
end

