function cltf = smithCltf(tfPlant, deadTime, controllerType)

arguments
    tfPlant             tf
    deadTime            double
    controllerType      {mustBeMember(controllerType, {'P', 'PI'})}
end

syms Kp Ki s
tfPlantSym = tf_to_sym(tfPlant);
delayTermSym = exp(-deadTime * s);

if controllerType == "P"
    controllerTf = Kp;
else
    controllerTf = (Kp*s + Ki)/s;
end

cltf = tfPlantSym*delayTermSym*controllerTf / ...
        (1 + tfPlantSym*controllerTf);

end