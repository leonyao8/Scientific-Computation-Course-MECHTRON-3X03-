import LinearAlgebra as linalg

function f(x)
    return linalg.diag(cos.(x))
end

X = [2.1 3.3 3.4 3.3; 3.3 0.5 3.8 0.9; 3.2 3.8 3.7 3.5; 3.3 0.9 1.4 0.2]; #machine 

A1 = convert.(Float32,X);
A2 = convert.(Float64,X);
difference = abs(maximum(A1) - maximum(A2));
relative = difference/eps(maximum(A1));
print("Float32: ")
println(f(A1));
print("Float64: ")
println(f(A2));
print("Difference: ")
println(difference);
print("Machine epsilon (Float32): ")
println(eps(maximum(A1)));
print("Difference compared to machine epsilon (Float32): ")
println(relative);
