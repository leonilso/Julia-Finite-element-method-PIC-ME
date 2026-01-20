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
function ϕ1D(initCoord, finalCoord, n)
	h = (finalCoord - initCoord) / n
	nodes = [initCoord + i*h for i in 0:n]
	function ϕfunc(i)
		if i == 1
			return x->(x>nodes[i+1] ? 0 : (nodes[i+1]-x)/h)
		elseif i == n+1
			return x->(x<nodes[i-1] ? 0 : (x-nodes[i-1])/h)
		else 
			return x->(x < nodes[i-1] ? 0 : (x < nodes[i] ? (x-nodes[i-1])/h : (x < nodes[i+1] ? (nodes[i+1]-x)/h : 0))) 
		end
	end
	function dϕfunc(i)
	    if i == 1
	        return x->([x>nodes[i+1] ? 0 : -1/h])
	    elseif i == n+1
	        return x->([x<nodes[i-1] ? 0 : 1/h])
	    else 
	        return x->(x .< nodes[i-1] ? [0] : (x .< nodes[i] ? [1/h] : (x .< nodes[i+1] ? [-1/h] : [0])))
	    end
	end

	ϕ = [ϕfunc(i) for i in 1:n+1]
	dϕ = [dϕfunc(i) for i in 1:n+1]
	nodes, ϕ, dϕ
end;

# ╔═╡ 531bbdd8-3a17-4008-8961-cf1d07956d8d
ϕ, ∇ϕ, nodes, nodesx, nodesy = let
    nodesx, ϕx, dϕx = ϕ1D(xinit, xend, nx)
    nodesy, ϕy, dϕy = ϕ1D(yinit, yend, ny)
    ϕ = []
	∇ϕ = []
	nodes = []
	for j in 1:ny+1
    	for i in 1:nx+1
            push!(ϕ, (x,y)->ϕx[i](x)*ϕy[j](y))
			push!(∇ϕ, (x,y)->[dϕx[i](x)*ϕy[j](y), ϕx[i](x)*dϕy[j](y)])
			push!(nodes, (nodesx[i], nodesy[j]))
        end
    end
	ϕ, ∇ϕ, nodes, nodesx, nodesy
end

# ╔═╡ b20cdec6-a7e8-414a-ba71-aba985f780ac
time = 10

# ╔═╡ 8968c464-cd5c-4692-805d-296f4eef76e1
tempo = collect(1:time)

# ╔═╡ ddf4007b-8be3-4d38-8950-60167c162e62


# ╔═╡ 9cd313fb-3d33-4a14-8efe-9f449b129e8b


# ╔═╡ 0b346b76-41f4-4c93-9780-a2375239687c


# ╔═╡ f4ed5192-35dd-4fb9-8e93-0aa3fb93d7b4


# ╔═╡ 7a59c765-a197-47ef-8e97-9c3fef9eb147


# ╔═╡ d9d4f1c5-c546-4f3a-aab0-bd7f5394f242


# ╔═╡ 4b6d9bf4-a138-46e8-b3c1-283034cb202a


# ╔═╡ cf962e26-181f-4c44-9c52-d0e3dd88654f


# ╔═╡ 0ce44d34-1807-44c5-b1be-cf749d039454


# ╔═╡ a50ee695-f522-4767-9475-63a9f9e32ef8


# ╔═╡ ef304fc2-3c84-4f2c-99c8-0a7db6224cdc


# ╔═╡ 055152b0-a82b-4af0-a04a-ef956e9b9042


# ╔═╡ 9a5c9507-60ab-4217-bcaf-9605dca4d149


# ╔═╡ 208a6952-a9f5-4aff-8c9d-477d5a6a986d


# ╔═╡ f8c5d57d-96dc-42e5-b2b0-98f5861f95cc


# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[compat]
Cubature = "~1.5.1"
ForwardDiff = "~0.10.35"
PlotlyJS = "~0.18.10"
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
# ╠═400a6082-df2c-4b3f-b59e-cc9472113c00
# ╠═65f8ab3b-ad2e-4cc1-ac34-d9741efd7bc0
# ╠═531bbdd8-3a17-4008-8961-cf1d07956d8d
# ╠═b20cdec6-a7e8-414a-ba71-aba985f780ac
# ╠═8968c464-cd5c-4692-805d-296f4eef76e1
# ╠═ddf4007b-8be3-4d38-8950-60167c162e62
# ╠═9cd313fb-3d33-4a14-8efe-9f449b129e8b
# ╠═0b346b76-41f4-4c93-9780-a2375239687c
# ╠═f4ed5192-35dd-4fb9-8e93-0aa3fb93d7b4
# ╠═7a59c765-a197-47ef-8e97-9c3fef9eb147
# ╠═d9d4f1c5-c546-4f3a-aab0-bd7f5394f242
# ╠═4b6d9bf4-a138-46e8-b3c1-283034cb202a
# ╠═cf962e26-181f-4c44-9c52-d0e3dd88654f
# ╠═0ce44d34-1807-44c5-b1be-cf749d039454
# ╠═a50ee695-f522-4767-9475-63a9f9e32ef8
# ╠═ef304fc2-3c84-4f2c-99c8-0a7db6224cdc
# ╠═055152b0-a82b-4af0-a04a-ef956e9b9042
# ╠═9a5c9507-60ab-4217-bcaf-9605dca4d149
# ╠═208a6952-a9f5-4aff-8c9d-477d5a6a986d
# ╠═f8c5d57d-96dc-42e5-b2b0-98f5861f95cc
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
