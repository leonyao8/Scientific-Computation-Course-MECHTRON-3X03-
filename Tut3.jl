import LinearAlgebra as linalg
import Random as ran
using Plots

ran.seed!(2025);

function generate(n)
    A = ran.randn(n, n);
    A = linalg.Symmetric(A);
    evals = linalg.eigvals(A);
    return evals
end

B = generate(7)
print(B)
#print(abs.(B))
println(" ")
print("Highest magnitude: ")
println(maximum(abs.(B)))
print("Lowest magnitude: ")
println(minimum(abs.(B)))

T = []

for i in 2:10
    d = generate(128)
    append!(T, d)
end

histogram(T, label=string("n = 1280"))
title!("Distribution")
xlabel!("Eigenvalue")
ylabel!("Frequency")
    
