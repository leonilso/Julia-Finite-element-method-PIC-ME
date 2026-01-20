### A Pluto.jl notebook ###
# v0.19.25

using Markdown
using InteractiveUtils

# ╔═╡ 8aa19203-bd7b-4d83-89b4-ac83514ae7c3
md"""
```math
\begin{cases}
\dfrac{d u}{dx} = x, \quad x\in[0,2],\\
u(2) = 0
\end{cases}
```
"""

# ╔═╡ f15a02a5-5c61-4829-9f53-25c9b247a996
md"""
```math
u(x) = \frac{x^2}{2} -2
```
"""

# ╔═╡ 789249a6-6418-11ed-27e1-5738f82912a0
md"""
```math
\frac{d^2 u}{dx^2} = u, \quad x\in[0,2].
```
"""

# ╔═╡ 09b5815c-da89-4f04-9909-6222d1223c75
md"""
```math
\dfrac{d u}{dx} = e^x + c_1 
```
"""

# ╔═╡ 8e84ce90-2d84-4009-9e95-0103b450af50
md"""
```math
u(x) = e^x + c_1x + c_2 
```
"""

# ╔═╡ e7784835-72a5-4d72-b7d2-38894293d22d
md"""
```math
\begin{cases}
\dfrac{d^2 u}{dx^2} = -u, \quad x\in[0,2],\\
u(0) = 2,\\
u(2) = \pi.
\end{cases}
```
"""

# ╔═╡ f049dae7-74c8-41b4-945f-2e0bd30da899
md"""
```math
\dfrac{d^2 u}{dx^2}v = -uv, \quad x\in[0,2],
```
"""

# ╔═╡ 23f6e4b1-556b-4ee3-992f-2a0248457a9b
md"""
```math
\int_{0}^{2}\frac{d^2 u}{dx^2}v\, dx = \int_{0}^{2}-uv\, dx\quad \forall v.
```
"""

# ╔═╡ e19ea6a1-95a7-4bd2-a9f5-323356334913
md"""
```math
-\int_{0}^{2}\frac{d u}{dx}\frac{dv}{dx}\, dx  + \left[\frac{d u}{dx}v\right]_0^2= \int_{0}^{2}-uv\, dx\quad \forall v.
```
"""

# ╔═╡ 849e1bfe-2ace-4164-893a-0fb8fb85f5ad
md"""
```math
-\int_{0}^{2}\frac{d u}{dx}\frac{dv}{dx}\, dx + \left[\frac{d u}{dx}(2)v(2)-\frac{d u}{dx}(0)v(0)\right]= \int_{0}^{2}-uv\, dx\quad \forall v.
```
"""

# ╔═╡ 012a4cea-5dd1-4a02-b549-917fe23b7c9b
md"""
```math
-\int_{0}^{2}\frac{d u}{dx}\frac{dv}{dx}\, dx = \int_{0}^{2}-uv\, dx\quad \forall v.
```
"""

# ╔═╡ 76267ffa-8dae-4c09-a11c-af9f81ad2eb6
md"""
```math
-\int_{0}^{2}\frac{d u}{dx}\frac{dv}{dx}\, dx = -\int_{0}^{2}uv\, dx\quad \forall v.
```
"""

# ╔═╡ 5e5f876b-3a6c-465c-9cf7-7aef1a0b2364
md"""
```math
\left\langle \frac{d u}{dx},\frac{d v}{dx} \right\rangle = \langle u,v \rangle \quad \forall v.
```
"""

# ╔═╡ 5bb4821e-4edb-4b05-b08d-345be2de517b
md"""
```math
\begin{cases}
K\dfrac{d^2 u}{dx^2} = \frac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[0,L],\\
u(0) = u_0,\\
u(L) = u_L.
\end{cases}
```
"""

# ╔═╡ 501acc98-fc02-4d80-839f-b5b67f93a36a
md"""
### Método de Galerkin
```math
u(x) = \bar{u}(x)+\hat{u}(x)
```
"""

# ╔═╡ 5e5273fc-fb0b-4871-8dd7-0be817e74ae1
md"""
### Método de Petrov-Galerkin
"""

# ╔═╡ b4b9e2d9-52db-4669-a249-78171ba02e1b
md"""
```math
\begin{cases}
K\dfrac{d^2 u}{dx^2}v = \frac{2h(a+b)}{ab}(u-u_{ar})v, \quad x\in[0,L], \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ 453ad21d-685c-4c31-a294-de0ecea3d7da
md"""
```math
\begin{cases}
\int_0^L K\dfrac{d^2 u}{dx^2}v\,dx = \int_0^L \frac{2h(a+b)}{ab}(u-u_{ar})v\,dx, \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ 8cda3008-eb05-46ff-89b1-4ed63e6faf50
md"""
```math
\begin{cases}
K \int_0^L \dfrac{d^2 u}{dx^2}v\,dx = \int_0^L (gu-gu_{ar})v\,dx, \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ e4aeb397-ba6d-45c7-9388-e016ca8b2bfc
md"""
```math
\begin{cases}
K \int_0^L \dfrac{d^2 u}{dx^2}v\,dx - \int_0^L guv\,dx = - \int_0^L gu_{ar}v\,dx, \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ e4638457-cde0-40c2-a092-e2f30f853673
md"""
```math
\begin{cases}
-K \int_0^L \dfrac{du}{dx}\dfrac{dv}{dx}\,dx + K\left[\dfrac{du}{dx}v\right]_0^L - \int_0^L guv\,dx = - \int_0^L gu_{ar}v\,dx, \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ fa8023f7-6194-4397-8014-905903be4b33
md"""
```math
\begin{cases}
-K \int_0^L \dfrac{du}{dx}\dfrac{dv}{dx}\,dx + K\left[\dfrac{du}{dx}(L)v(L) - \dfrac{du}{dx}(0)v(0)\right] - \int_0^L guv\,dx = - \int_0^L gu_{ar}v\,dx, \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ d3a37879-ca21-433c-9719-7b29f4802266
md"""
```math
\begin{cases}
K \int_0^L \dfrac{du}{dx}\dfrac{dv}{dx}\,dx + g\int_0^L uv\,dx = g\int_0^L u_{ar}v\,dx, \quad \forall v\\
u(0) = u_0,\\
u(L) = u_L,\\
v(0) = 0,\\
v(L) = 0.
\end{cases}
```
"""

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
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
# ╠═8aa19203-bd7b-4d83-89b4-ac83514ae7c3
# ╠═f15a02a5-5c61-4829-9f53-25c9b247a996
# ╠═789249a6-6418-11ed-27e1-5738f82912a0
# ╠═09b5815c-da89-4f04-9909-6222d1223c75
# ╠═8e84ce90-2d84-4009-9e95-0103b450af50
# ╠═e7784835-72a5-4d72-b7d2-38894293d22d
# ╠═f049dae7-74c8-41b4-945f-2e0bd30da899
# ╠═23f6e4b1-556b-4ee3-992f-2a0248457a9b
# ╠═e19ea6a1-95a7-4bd2-a9f5-323356334913
# ╠═849e1bfe-2ace-4164-893a-0fb8fb85f5ad
# ╠═012a4cea-5dd1-4a02-b549-917fe23b7c9b
# ╠═76267ffa-8dae-4c09-a11c-af9f81ad2eb6
# ╠═5e5f876b-3a6c-465c-9cf7-7aef1a0b2364
# ╠═5bb4821e-4edb-4b05-b08d-345be2de517b
# ╟─501acc98-fc02-4d80-839f-b5b67f93a36a
# ╟─5e5273fc-fb0b-4871-8dd7-0be817e74ae1
# ╟─b4b9e2d9-52db-4669-a249-78171ba02e1b
# ╟─453ad21d-685c-4c31-a294-de0ecea3d7da
# ╟─8cda3008-eb05-46ff-89b1-4ed63e6faf50
# ╟─e4aeb397-ba6d-45c7-9388-e016ca8b2bfc
# ╟─e4638457-cde0-40c2-a092-e2f30f853673
# ╟─fa8023f7-6194-4397-8014-905903be4b33
# ╟─d3a37879-ca21-433c-9719-7b29f4802266
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
