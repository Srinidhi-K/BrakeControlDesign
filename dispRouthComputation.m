% Demonstrates P and PI controller stability analysis with unity feedback.

function dispRouthComputation(M, L, conditionsStruct, controllerType)

arguments
    M
    L
    conditionsStruct
    controllerType      {mustBeMember(controllerType, {'P', 'PI'})}
end
syms Kp Ki
digits(3)
disp(controllerType + " controller :");
disp('Routh array M:');
disp(vpa(M))
disp('First column L:');
disp(vpa(L))
disp('Stability conditions:');
conditionsStruct.conditions = simplify(conditionsStruct.conditions, 'Steps', 100);
if controllerType == "P"
    disp(subs(conditionsStruct.conditions, conditionsStruct.Kp, Kp));
else
    disp(subs(conditionsStruct.conditions, [conditionsStruct.Kp conditionsStruct.Ki], [Kp, Ki]));
end
% Matlab fails to simplify the stability conditions for a Kp and Ki gains
% for a PI Controller, so that the conditions are easily interpretable.
% Contains extremely huge exponents that it fails to simplify it further. 

% Improvement to be done if possible.

end



