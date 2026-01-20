### A Pluto.jl notebook ###
# v0.19.9

using Markdown
using InteractiveUtils

# ╔═╡ dd88ff20-e928-11ed-282f-0bce0d6b7fc8
function sigmoid(x)
    return 1.0 ./ (1.0 .+ exp(.-x))
end

# ╔═╡ 771120dd-25bf-402d-afd5-ab1f7574aee7
function initialize_weights(n_inputs, n_hidden, n_outputs)
    W1 = randn(n_hidden, n_inputs) * sqrt(2/n_inputs)
    b1 = zeros(n_hidden, 1)
    W2 = randn(n_outputs, n_hidden) * sqrt(2/n_hidden)
    b2 = zeros(n_outputs, 1)
    return (W1, b1, W2, b2)
end

# ╔═╡ 11b433ee-b5e9-4da2-a389-3e039f619a81
function update_weights(W1, b1, W2, b2, dW1, db1, dW2, db2, learning_rate)
    W1 -= learning_rate * dW1
    b1 -= learning_rate * db1
    W2 -= learning_rate * dW2
    b2 -= learning_rate * db2
    return (W1, b1, W2, b2)
end

# ╔═╡ 6a58575b-3bf3-4c2e-a300-e3d3edaf4cbd
function train_xor(n_inputs, n_hidden, n_outputs, learning_rate, n_epochs)
    # Inicializar os pesos da rede
    (W1, b1, W2, b2) = initialize_weights(n_inputs, n_hidden, n_outputs)
    
    # Definir os dados de entrada e saída para o problema XOR
    inputs = [[0, 0], [0, 1], [1, 0], [1, 1]]
    outputs = [0, 1, 1, 0]
    
    # Treinar a rede neural
    for epoch in 1:n_epochs
        for i in 1:length(inputs)
            # Forward pass
            x = inputs[i]'
            z1 = W1 * x' .+ b1
            a1 = sigmoid.(z1)
            z2 = W2 * a1 .+ b2
            y = sigmoid(z2)[1]
            
            # Calcular o erro da saída
            error = outputs[i] - y
            
            # Backward pass
            delta2 = error * y * (1 .- y)
            delta1 = (W2' * delta2) .* a1 .* (1 .- a1)[:, 1]
            
            # Calcular os gradientes
            dW2 = delta2 * a1'
            db2 = delta2
            dW1 = delta1 * x'
            db1 = delta1
            
            # Atualizar os pesos
            (W1, b1, W2, b2) = update_weights(W1, b1, W2, b2, dW1, db1, dW2, db2, learning_rate)
        end
    end
    
    # Retornar os pesos treinados
    return (W1, b1, W2, b2)
end

# ╔═╡ 8babec1f-8e74-4717-a728-6de67efafb9b
function test_xor(W1, b1, W2, b2, inputs)
    outputs = []
    for i in 1:length(inputs)
        # Forward pass
        x = inputs[i]'
        z1 = W1 * x' .+ b1
        a1 = sigmoid.(z1)
        z2 = W2 * a1 .+ b2
        y = sigmoid(z2)[1]
        
        # Adicionar a saída prevista ao vetor de saídas
        push!(outputs, round(y))
    end
    return outputs
end

# ╔═╡ 2090063d-9a9f-457a-bc80-6fc0d075cd8a
n_inputs = 2

# ╔═╡ aeb0b162-d246-4f02-ab19-55ad37d30070
n_hidden = 2

# ╔═╡ dc162a0f-79e7-40d3-92da-2bc2eebbc2f0
n_outputs = 1

# ╔═╡ 3bc0b5c9-dddd-439e-afa3-c463904c8060
learning_rate = 0.1

# ╔═╡ 2e89b4bf-076a-4e59-8653-2bce5d439567
n_epochs = 10000

# ╔═╡ d672fe1e-d43e-4633-ac12-cd9873ce6e76
(W1, b1, W2, b2) = train_xor(n_inputs, n_hidden, n_outputs, learning_rate, n_epochs)

# ╔═╡ 273e4ec9-c983-4709-a082-1bdc22bfac5f
inputs = [[0, 0], [0, 1], [1, 0], [1, 1]]

# ╔═╡ 471519e1-32a3-47cf-837e-8e45d6695a9b
outputs = test_xor(W1, b1, W2, b2, inputs)

# ╔═╡ 142ba9d1-c2e6-4605-8d54-263d62d79625
println("Saídas previstas: ", outputs)

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.8.2"
manifest_format = "2.0"
project_hash = "da39a3ee5e6b4b0d3255bfef95601890afd80709"

[deps]
"""

# ╔═╡ Cell order:
# ╠═dd88ff20-e928-11ed-282f-0bce0d6b7fc8
# ╠═771120dd-25bf-402d-afd5-ab1f7574aee7
# ╠═11b433ee-b5e9-4da2-a389-3e039f619a81
# ╠═6a58575b-3bf3-4c2e-a300-e3d3edaf4cbd
# ╠═8babec1f-8e74-4717-a728-6de67efafb9b
# ╠═2090063d-9a9f-457a-bc80-6fc0d075cd8a
# ╠═aeb0b162-d246-4f02-ab19-55ad37d30070
# ╠═dc162a0f-79e7-40d3-92da-2bc2eebbc2f0
# ╠═3bc0b5c9-dddd-439e-afa3-c463904c8060
# ╠═2e89b4bf-076a-4e59-8653-2bce5d439567
# ╠═d672fe1e-d43e-4633-ac12-cd9873ce6e76
# ╠═273e4ec9-c983-4709-a082-1bdc22bfac5f
# ╠═471519e1-32a3-47cf-837e-8e45d6695a9b
# ╠═142ba9d1-c2e6-4605-8d54-263d62d79625
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
