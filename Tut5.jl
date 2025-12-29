import LinearAlgebra as linalg
import Random as ran
import Plots as plt
n = 6;
x = -6:0.1:6;
X = [-5, -3, -3, 0, 3, 5];
Y = [5.538, 2.521, 2.452, 0.780, 0.243, 0.084];

A = [X'*X sum(X); sum(X) n];
b = [X'*Y; sum(Y)];
Coeff = A \ b;

display(Coeff);

p(x) = @. Coeff[1]*x+Coeff[2];

logY = log.(Y)
Aexp = [X'*X sum(X); sum(X) n]
bexp = [X'*logY; sum(logY)];

Coeff_exp = Aexp \ bexp;

display(Coeff_exp);

t(x) = @. exp(Coeff_exp[2]) * exp.(Coeff_exp[1] * x);
plt.plot(x, t(x), label="Exponential")
plt.plot!(x,p(x),label="Linear")
plt.scatter!(X,Y,label=false)

#residual for part 1
differences_p1 = [];
sum_p1 = 0;
for i in 1:6
    append!(differences_p1, abs(abs(p(X[i])) - abs(Y[i])));
    global sum_p1 += abs(abs(p(X[i])) - abs(Y[i]));
end
println(" ")
println("Linear Function");
print("Max: ")
println(maximum(differences_p1));
print("Cumulative: ");
println(sum_p1);

println(" ")
#residual for part 2
differences_p2 = [];
sum_p2 = 0;
for q in 1:6
    append!(differences_p2, abs(abs(t(X[q])) - abs(Y[q])));
    global sum_p2 += abs(abs(t(X[q])) - abs(Y[q]));
end
println("Exponential Function");
print("Max: ")
println(maximum(differences_p2));
print("Cumulative: ");
println(sum_p2);