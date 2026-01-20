### A Pluto.jl notebook ###
# v0.19.25

using Markdown
using InteractiveUtils

# ╔═╡ 24c32390-fa66-11ed-0f76-7713f9598446
using ForwardDiff, QuadGK , Cubature , LinearAlgebra, Plots, PlutoUI

# ╔═╡ 5217c06e-5a77-4b98-8094-5e03ded86fe1
import PlotlyJS

# ╔═╡ d87d3e58-1ab0-4af1-994f-411445faea07
plotlyjs()

# ╔═╡ 0350d992-0989-449c-bcf9-f2e25bdec13f


# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[compat]
Cubature = "~1.5.1"
ForwardDiff = "~0.10.35"
Plots = "~1.38.12"
PlutoUI = "~0.7.51"
QuadGK = "~2.8.2"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.8.5"
manifest_format = "2.0"
project_hash = "da39a3ee5e6b4b0d3255bfef95601890afd80709"

[deps]
"""

# ╔═╡ Cell order:
# ╠═24c32390-fa66-11ed-0f76-7713f9598446
# ╠═5217c06e-5a77-4b98-8094-5e03ded86fe1
# ╠═d87d3e58-1ab0-4af1-994f-411445faea07
# ╠═0350d992-0989-449c-bcf9-f2e25bdec13f
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
