import LinearAlgebra as linalg
import Random as ran
using Plots

ran.seed!(2025);


A = ran.rand(5, 5);

ABig = BigFloat.(A);
ABig = 4*ABig;
ABig = ABig .- 2;

b = ran.rand(5, 1);

bBig = BigFloat.(b);
bBig = 4*bBig;
bBig = bBig .- 2;

A64 = Float64.(A);
A64 = 4*A64;
A64 = A64 .- 2;

b64 = Float64.(b);
b64 = 4*b64;
b64 = b64 .- 2;

    
x64 = A64 \ b64;
xBig = ABig \ bBig;

# println(x64);
# println(xBig);
println("Condition Number")
println(linalg.cond(A));
println("Norm")
println(linalg.norm(x64 - xBig));
println("A")
println(A);