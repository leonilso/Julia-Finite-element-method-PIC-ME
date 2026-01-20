### A Pluto.jl notebook ###
# v0.19.9

using Markdown
using InteractiveUtils

# ╔═╡ fb369910-ea86-11ed-16d9-69e29db58a34
md"# Rede neural MPL"

# ╔═╡ f1fa45c4-3f75-44cc-80f1-78f20fabc3cb
md"Dentro de uma rede neural MPL existem três caracteristicas distintas:"

# ╔═╡ 58a111a0-435e-4dad-9127-df77528c3ad4
md"Função de ativação;"

# ╔═╡ b51e7100-7242-4bf6-8edf-60c538878798
md"Número de camadas e unidades intermediárias;"

# ╔═╡ a3c03655-ae15-4747-9ef8-f2876c8a804a
md"Forma de conexões."

# ╔═╡ c59e9061-2f44-4973-9f63-aa247193ff3a
md"Essas caracteristicas são usadas para o processo de retropropagação do erro, em que temos a fase de propragação do sinal funcional (feedfoward) e a fase de retropropagação do erro (backpropagation)."

# ╔═╡ 948e1b5b-f42c-4ea4-80ac-c024a9bb86ff


# ╔═╡ 2f63f336-f3e5-4ef1-a137-97506a17ff2c
md"A fase de feedforward pode ser escrita desse modo, para um caso de dois neurônios de entrada e dois neurônios da camada oculta:"

# ╔═╡ d3b994be-6856-4707-8477-b476b48fbafe
md"$[f(Wi_{11} * e_{1} + Wi_{12} * e_{2} + bi_1)
] = [o_{1}]$"

# ╔═╡ a816f1f4-35e6-4320-a436-dcd4b8ba66e2
md"$[f(Wi_{21} * e_{1} + Wi_{22} * e_{2} + bi_2)] = [o_2]$"

# ╔═╡ 6d359842-dda2-4522-b7b1-05dfd809e3ce
md"O princípio é o mesmo para quantas camadas for. A função f é nossa função de ativação, os $W$ são as conexões, os $e$ são nossos neurônios de entrada, e os $o$ nossos neurônios da oculta, os $b$ são as bias que no processo de treinamento da rede neural são ajustadas para o aprendizado."

# ╔═╡ aded60d1-88e9-4abe-b813-094c48219187
md"$[f(o_1*Wo_{11} + o_2*Wo_{12} + bo_1)] = [S_1]$"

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
# ╟─fb369910-ea86-11ed-16d9-69e29db58a34
# ╟─f1fa45c4-3f75-44cc-80f1-78f20fabc3cb
# ╟─58a111a0-435e-4dad-9127-df77528c3ad4
# ╟─b51e7100-7242-4bf6-8edf-60c538878798
# ╟─a3c03655-ae15-4747-9ef8-f2876c8a804a
# ╟─c59e9061-2f44-4973-9f63-aa247193ff3a
# ╠═948e1b5b-f42c-4ea4-80ac-c024a9bb86ff
# ╟─2f63f336-f3e5-4ef1-a137-97506a17ff2c
# ╟─d3b994be-6856-4707-8477-b476b48fbafe
# ╟─a816f1f4-35e6-4320-a436-dcd4b8ba66e2
# ╟─6d359842-dda2-4522-b7b1-05dfd809e3ce
# ╟─aded60d1-88e9-4abe-b813-094c48219187
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
