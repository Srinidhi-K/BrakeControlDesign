function cltf = padeCltf(oltf, controllerType, feedbackTf)

arguments
    oltf                tf
    controllerType      {mustBeMember(controllerType, {'P', 'PI'})}
    feedbackTf          tf = 1
end
syms Kp Ki s

if controllerType == "P"
    C = Kp;
else
    C = (Kp*s + Ki)/s;
end

plantSym = tf_to_sym(oltf);
feedbackSym = tf_to_sym(feedbackTf);
cltf = C * plantSym * feedbackSym/ (1 + C * plantSym * feedbackSym);
end