### A Pluto.jl notebook ###
# v0.19.9

using Markdown
using InteractiveUtils

# ╔═╡ 61905df0-cd12-11ed-15ca-6361413866d8
md"""
```math
$u$ e $v$ são funções que satisfazem as condições de contorno de Dirichlet em $\partial\Omega$, o contorno de $\Omega$.
$\Delta$ é o operador Laplaciano, que é definido como a soma das segundas derivadas parciais de uma função.
$\nabla$ é o operador gradiente, que é um vetor que aponta na direção de maior crescimento da função. $\mathbf{n}$ é um vetor normal unitário que aponta para fora do contorno $\partial \Omega$.
$K$ é uma constante que pode depender das propriedades físicas do problema em questão, como a condutividade térmica ou a permeabilidade hidráulica.
O primeiro termo à direita é a integral do produto interno dos gradientes de $u$ e $v$ em $\Omega$.
O segundo termo à direita é a integral do produto interno entre o gradiente de $u$ e a normal externa $\mathbf{n}$ em $\partial\Omega$, multiplicado por $v$.
```
"""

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
# ╠═61905df0-cd12-11ed-15ca-6361413866d8
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
