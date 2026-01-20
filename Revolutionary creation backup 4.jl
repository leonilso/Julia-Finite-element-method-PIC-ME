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
xinit, xend, yinit, yend = 0., 1., 0., 1.

# ╔═╡ 400a6082-df2c-4b3f-b59e-cc9472113c00
nx, ny = 5, 5

# ╔═╡ 65f8ab3b-ad2e-4cc1-ac34-d9741efd7bc0


# ╔═╡ Cell order:
# ╠═24c32390-fa66-11ed-0f76-7713f9598446
# ╠═5217c06e-5a77-4b98-8094-5e03ded86fe1
# ╠═d87d3e58-1ab0-4af1-994f-411445faea07
# ╠═0350d992-0989-449c-bcf9-f2e25bdec13f
# ╠═400a6082-df2c-4b3f-b59e-cc9472113c00
# ╠═65f8ab3b-ad2e-4cc1-ac34-d9741efd7bc0
