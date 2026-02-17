## Dictionaries
ValuesofFundamentalPhysicalConstants = Dict(
    [
        ("c", 299792458), #                  M/s^2
        ("c2",931.4940954), #               MeV/C^2
        ("Na",6.022140857*10^23), #         mol^(-1)
        ("AMUkg",1.660539040*10^(-27)), #   kg
        ("AMUMeV",931.4940954), #           MeV/c^2
    ]
)

IsotopeMasses = Dict(
[
("e",0.000548579909070),
("n1" , 1.00866491585),
("H1" , 1.00782503223),
("H2", 2.01410177812),
("H3" , 3.01604927791) ,
("He4" , 4.00260325413),
("He3" , 3.01602932008) ,
("He4" , 4.00260325413),
("Li6" , 6.01512288742),
("Li7" , 7.01600343659),
("B10" , 10.012936949),
("C12" , 12),
("C13", 13.00335483507),
("C14" , 14.00324198843),
("N13" , 13.005738609),
("N14" , 14.00307400443),
("O17" , 16.99915961286)
]
)

## Functions 
function SolverQ(X,a,Y,b)
    
    Q = ((X + a) - (Y + b)) * ValuesofFundamentalPhysicalConstants["c2"]
    
    return Q
end

function ThermoFavorabilityDet(Q)
if Q < 0
    return "Endothermic", Q
else
    return "Exotehrmic", Q
end

end

function KinematicThreshold(Q,X,a)
    return -Q * (1 + a/X)
end

function ColoumbicThreshold(Za,Zx,Aa,Ax)
    return (1.2 * Za*Zx)/(Aa^(1/3) + Ax^(1/3))
end

function MacroscopicCrossSection()
    return
end

function MeanFreePath()
    return
end

## Problem Space
using Printf
#println(CalculateColoumbicThreshold(2,7,4,14))
#println(CalculateKinematicThreshold(CalculateQ(N14,He4,O17,H1),N14,He4))
@printf "Q &= ((%.9f - %.9f)- (%.9f + %.9f))" IsotopeMasses["N13"] IsotopeMasses["e"] IsotopeMasses["C13"] IsotopeMasses["e"]
println()
println(CalculateQ(IsotopeMasses["N13"]-IsotopeMasses["e"],0, IsotopeMasses["C13"]+IsotopeMasses["e"],0))