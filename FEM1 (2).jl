### A Pluto.jl notebook ###
# v0.19.9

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

# ╔═╡ 28427c58-b54f-4d43-8a2b-910e5da933b7
md"""
```math
K\dfrac{d^2 u}{dx^2} = \frac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[0,L],
```
"""

# ╔═╡ 938a1d70-ec4c-4485-a351-77aa2f1ac298
md"""
```math
\int_0^L K\dfrac{d^2 u}{dx^2}\, dx = \int_0^L\frac{2h(a+b)}{ab}(u-u_{ar})\, dx
```
"""

# ╔═╡ 67cf2ab9-65f8-4c57-871d-62f1cb3746d7
md"""
```math
K\int_0^L \dfrac{d^2 u}{dx^2}\, dx = \frac{2h(a+b)}{ab}\int_0^L(u-u_{ar})\, dx
```
"""

# ╔═╡ 083ebacc-e497-4b15-a2fd-6e4124eeeb00
md"""
```math
K\int_0^L \dfrac{d}{dx}\dfrac{d u}{dx}\, dx = \frac{2h(a+b)}{ab}\int_0^L(u-u_{ar})\, dx
```
"""

# ╔═╡ f611043c-627c-4072-a505-ffd44f893c9c
md"""
```math
K\left[\dfrac{d u}{dx} (L) - \dfrac{d u}{dx}(0)\right] = \frac{2h(a+b)}{ab}\int_0^L(u-u_{ar})\, dx
```
"""

# ╔═╡ 209c43f8-4714-40eb-9201-bcb289a27392
md"""
```math
\dfrac{d u}{dx} (L) - \dfrac{d u}{dx}(0) = \frac{2h(a+b)}{Kab}\int_0^L(u-u_{ar})\, dx
```
"""

# ╔═╡ e429146a-b9c7-4fbf-a1d6-f7d652efe93d
md"""
```math
\dfrac{d u}{dx}(0) = -\frac{2h(a+b)}{Kab}\int_0^L(u-u_{ar})\, dx
```
"""

# ╔═╡ 09c3ca34-f3dd-40f6-95e6-5f7c6c2340bd
md"""
```math
\begin{cases}
K\dfrac{d^2 u}{dx^2} = \frac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[0,L],\\
\dfrac{d u}{dx}(0) = -\frac{2h(a+b)}{Kab}\int_0^L(u-u_{ar})\, dx,\\
\dfrac{d u}{dx}(L) = 0.
\end{cases}
```
"""

# ╔═╡ 04e2c650-10b6-451c-9e09-e2ce96e93d36
dados = [0.10 95;
0.14 86;
0.18 77;
0.22 70;
0.26 65;
0.30 60;
0.34 55;
0.38 52;
0.42 49;
0.46 46;
0.50 44;
0.54 42;
0.58 41;
0.62 40;
0.66 40][:,2];

# ╔═╡ 98edef7e-6b87-4686-b4b6-c36befbe3789
begin
	integral = 0.
	for i in 1:14
		baseMedia = 0.5*((dados[i+1]-25)+(dados[i]-25))
		altura = 0.04
		integral = integral + baseMedia*altura
	end
	constante = -2*13.6*(0.01+0.01)/(408.28*0.01*0.01)
	constante * integral
end

# ╔═╡ 3940c018-2803-49dd-b2e9-113cc0fcc746
md"""
```math
\begin{cases}
K\dfrac{d^2 u}{dx^2} = \frac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[0,L],\\
\dfrac{d u}{dx}(0) = -\frac{2h(a+b)}{Kab}\int_0^L(u-u_{ar})\, dx \approx -236.90408543156667,\\
\dfrac{d u}{dx}(L) = 0.
\end{cases}
```
"""

# ╔═╡ 71721203-b0c6-4180-a0fa-32b463cdd46a
md"""
```math
\begin{cases}
-K \int_0^L \dfrac{du}{dx}\dfrac{dv}{dx}\,dx + K\left[\dfrac{du}{dx}(L)v(L) - \dfrac{du}{dx}(0)v(0)\right] - \int_0^L guv\,dx = - \int_0^L gu_{ar}v\,dx, \quad \forall v\\
\dfrac{d u}{dx}(0) = -236.90408543156667,\\
\dfrac{d u}{dx}(L) = 0,\\
\dfrac{d v}{dx}(0) = 0,\\
\dfrac{d v}{dx}(L) = 0.
\end{cases}
```
"""

# ╔═╡ 189baa70-7f16-4b88-8c25-d02adcc4a756
md"""
```math
\begin{cases}
-K \int_0^L \dfrac{du}{dx}\dfrac{dv}{dx}\,dx + -236.90408543156667 K v(L) - \int_0^L guv\,dx = - \int_0^L gu_{ar}v\,dx, \quad \forall v\\
\dfrac{d u}{dx}(0) = -236.90408543156667,\\
\dfrac{d u}{dx}(L) = 0,\\
\dfrac{d v}{dx}(0) = 0,\\
\dfrac{d v}{dx}(L) = 0.
\end{cases}
```
"""

# ╔═╡ cb27a8c4-9ad9-48d8-a413-bfe24bffc51c
md"""
```math
-K \int_0^L \dfrac{du}{dx}\dfrac{dv}{dx}\,dx + -236.90408543156667 K v(L) - \int_0^L guv\,dx = - \int_0^L gu_{ar}v\,dx, \quad \forall v
```
"""

# ╔═╡ 34716409-73f7-4fcb-84be-c097e1d42b8b
md"""
### Caso 2D
"""

# ╔═╡ fe2430a0-d3a6-4d1d-836e-f644e88116f8
md"""
```math
\nabla (x^2y^3) = \begin{bmatrix}
\dfrac{\partial}{\partial x}(x^2y^3)\\
\dfrac{\partial}{\partial y}(x^2y^3)
\end{bmatrix} = \begin{bmatrix}
\dfrac{\partial}{\partial x}(x^2y^3)\\
\dfrac{\partial}{\partial y}(x^2y^3)
\end{bmatrix} = \begin{bmatrix}
2xy^3\\
3x^2y^2
\end{bmatrix}
```
"""

# ╔═╡ fd954df3-d946-4f26-b6b2-c77e3bf5c54d
md"""
```math
\mathrm{div}\begin{bmatrix}
x^2\\
\sin(x)
\end{bmatrix} = \dfrac{\partial}{\partial x}(x^2) + \dfrac{\partial}{\partial y}(\sin(x)) = 2x
```
"""

# ╔═╡ 90f42728-b37e-4b72-9631-4eff67956cfb
md"""
```math
\begin{cases}
K\mathrm{div}\nabla u = \dfrac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[x_0,x_N],y\in[y_0,x_M].
\end{cases}
```
"""

# ╔═╡ eee774d9-db10-4501-819e-cd263aad3e6e
md"""
```math
\mathrm{div}\nabla u = \mathrm{div}\begin{bmatrix}\dfrac{\partial u}{\partial x}\\
\dfrac{\partial u}{\partial y}\end{bmatrix}=\dfrac{\partial }{\partial x}\dfrac{\partial u}{\partial x} + \dfrac{\partial }{\partial y}\dfrac{\partial u}{\partial y} = \dfrac{\partial^2u}{\partial x^2} + \dfrac{\partial^2u}{\partial y^2} = \Delta u 
```
""" #laplaciano de u

# ╔═╡ 16a1c1de-e101-481f-a279-9d29c58acf13
md"""
```math
\begin{cases}
K\Delta u = \dfrac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[x_0,x_N],y\in[y_0,x_M].
\end{cases}
```
"""

# ╔═╡ 4ba95c6d-3bab-4cf8-9cc2-a6e6f2d7cab8
md"""
```math
\begin{cases}
K\Delta uv = \dfrac{2h(a+b)}{ab}(u-u_{ar})v
\end{cases}
```
"""

# ╔═╡ 77562376-d9bf-4fd9-96e4-678eec5e3eb9
md"""
```math
\begin{cases}
\int_{y_0}^{y_M}\int_{x_0}^{x_N} K\Delta uv \,dx\,dy= \int_{y_0}^{y_M}\int_{x_0}^{x_N}\dfrac{2h(a+b)}{ab}(u-u_{ar})v \,dx\,dy
\end{cases}
```
"""

# ╔═╡ 45a056f0-6a77-4680-b156-428eb9ec172c
md"""
```math
\begin{cases}
\int\limits_\Omega K\Delta uv \, d\mathbf{x}= \int\limits_\Omega\dfrac{2h(a+b)}{ab}(u-u_{ar})v \, d\mathbf{x}
\end{cases}
```
"""

# ╔═╡ 77aca701-3b74-4d40-9270-a1625007e6c3
md"""
```math
K\int\limits_\Omega \Delta uv \, d\mathbf{x} = -K\int\limits_\Omega \nabla u \cdot \nabla v \, d\mathbf{x} + K \int\limits_{\partial \Omega} \nabla u \cdot \mathbf{n} v \, ds
```
"""

# ╔═╡ e81b219f-37a9-4943-8a64-b00c59f8a2db
md"""
```math
\begin{cases}
\int\limits_\Omega K\left(\dfrac{\partial^2u}{\partial x^2} + \dfrac{\partial^2u}{\partial y^2}\right)v \, d\mathbf{x}= \int\limits_\Omega\dfrac{2h(a+b)}{ab}(u-u_{ar})v \, d\mathbf{x}
\end{cases}
```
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
# ╠═28427c58-b54f-4d43-8a2b-910e5da933b7
# ╠═938a1d70-ec4c-4485-a351-77aa2f1ac298
# ╠═67cf2ab9-65f8-4c57-871d-62f1cb3746d7
# ╠═083ebacc-e497-4b15-a2fd-6e4124eeeb00
# ╠═f611043c-627c-4072-a505-ffd44f893c9c
# ╠═209c43f8-4714-40eb-9201-bcb289a27392
# ╠═e429146a-b9c7-4fbf-a1d6-f7d652efe93d
# ╠═09c3ca34-f3dd-40f6-95e6-5f7c6c2340bd
# ╠═04e2c650-10b6-451c-9e09-e2ce96e93d36
# ╠═98edef7e-6b87-4686-b4b6-c36befbe3789
# ╠═3940c018-2803-49dd-b2e9-113cc0fcc746
# ╠═71721203-b0c6-4180-a0fa-32b463cdd46a
# ╠═189baa70-7f16-4b88-8c25-d02adcc4a756
# ╠═cb27a8c4-9ad9-48d8-a413-bfe24bffc51c
# ╟─34716409-73f7-4fcb-84be-c097e1d42b8b
# ╠═fe2430a0-d3a6-4d1d-836e-f644e88116f8
# ╠═fd954df3-d946-4f26-b6b2-c77e3bf5c54d
# ╠═90f42728-b37e-4b72-9631-4eff67956cfb
# ╠═eee774d9-db10-4501-819e-cd263aad3e6e
# ╠═16a1c1de-e101-481f-a279-9d29c58acf13
# ╠═4ba95c6d-3bab-4cf8-9cc2-a6e6f2d7cab8
# ╠═77562376-d9bf-4fd9-96e4-678eec5e3eb9
# ╠═45a056f0-6a77-4680-b156-428eb9ec172c
# ╠═77aca701-3b74-4d40-9270-a1625007e6c3
# ╠═e81b219f-37a9-4943-8a64-b00c59f8a2db
