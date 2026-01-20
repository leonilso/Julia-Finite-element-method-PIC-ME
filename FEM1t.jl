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

# ╔═╡ 1662a48f-5c67-40e5-bfdf-68534dd6ab0d
md"""
# Expansão em Série de Taylor
"""

# ╔═╡ 80edd019-dbad-4758-be42-23b35409c1c2
md"""
```math
u(t) \approx u(t_0) + \left[\frac{\partial u}{\partial t}(t_0)\right](t-t_0)
```
"""

# ╔═╡ 27f7f34c-d41a-4526-8fd5-a63917c003eb
md"""
```math
u(t) \approx u(t_0) + \left[\frac{\partial u}{\partial t}(t_0)\right]\Delta t
```
"""

# ╔═╡ 67f61b34-d1de-43f3-9c26-ea591b9f13f7
md"""
```math
\left[\frac{\partial u}{\partial t}(t_0)\right]\Delta t \approx u(t) - u(t_0)
```
"""

# ╔═╡ 7fffe0f4-d9b9-4730-840c-5e343cb8ead8
md"""
## Euler explícito
"""

# ╔═╡ cd1eb323-b165-4f01-9bca-580da7c708cf
md"""
```math
\frac{\partial u}{\partial t}(t_0) \approx \frac{u(t) - u(t_0)}{\Delta t}
```
"""

# ╔═╡ 489261fe-893c-4741-9fd3-3d5b217e1b54
md"""
```math
\begin{cases}
\rho c_p \dfrac{\partial u}{\partial t} - K\dfrac{d^2 u}{dx^2} = - \dfrac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[0,L], t\in[0,T].\\
u(t,0) = u_0, \quad t\in[0,T]\\
u(t,L) = u_L, \quad t\in[0,T]\\
u(0,x) = \bar{u}(x), \quad x\in[0,L].
\end{cases}
```
"""

# ╔═╡ 28427c58-b54f-4d43-8a2b-910e5da933b7
md"""
```math
\rho c_p \dfrac{\partial u}{\partial t} - K\dfrac{d^2 u}{dx^2} = - \frac{2h(a+b)}{ab}(u-u_{ar}), \quad x\in[0,L], t\in[0,T].
```
"""

# ╔═╡ ad958a38-6194-4d78-a145-0fd0f7a5fcf8
md"""
```math
\rho c_p \dfrac{\partial u}{\partial t}(t_0,x) - K\dfrac{d^2 u}{dx^2}(t_0,x) = - \frac{2h(a+b)}{ab}(u(t_0,x)-u_{ar}), \quad x\in[0,L].
```
"""

# ╔═╡ a4f81c54-9f45-4fc0-8260-c9083c14b4c7
md"""
```math
\rho c_p  \frac{u(t,x) - u(t_0,x)}{\Delta t} - K\dfrac{d^2 u}{dx^2}(t_0,x) = - \frac{2h(a+b)}{ab}(u(t_0,x)-u_{ar}), \quad x\in[0,L].
```
"""

# ╔═╡ bc2b3e35-b09c-4744-aed2-829a005eca22
md"""
```math
u(t,x) = u(t_0,x) + \dfrac{\Delta t}{\rho c_p}K\dfrac{d^2 u}{dx^2}(t_0,x) - \dfrac{\Delta t}{\rho c_p}\frac{2h(a+b)}{ab}(u(t_0,x)-u_{ar}), \quad x\in[0,L].
```
"""

# ╔═╡ e9c07d16-2a44-4da5-b79a-25beb2abf4c2
md"""
```math
u(t,x) = u(t_0,x) + \dfrac{\Delta t}{\rho c_p}K\dfrac{d^2 u}{dx^2}(t_0,x) - \dfrac{\Delta t}{\rho c_p}G(u(t_0,x)-u_{ar}), \quad x\in[0,L].
```
"""

# ╔═╡ d335bc35-84b8-4bdd-a505-a5fe750b3d9c
md"""
```math
u(t,x) = u(t_0,x) + \dfrac{\Delta t}{\rho c_p}K\dfrac{d^2 u}{dx^2}(t_0,x) + \dfrac{\Delta t}{\rho c_p}Gu(t_0,x) -\dfrac{\Delta t}{\rho c_p}Gu_{ar}, \quad x\in[0,L].
```
"""

# ╔═╡ 11f994f1-d8fc-4328-97f1-ea2e7619e353
md"""
## Euler implícito
"""

# ╔═╡ 970af7c6-eb47-4204-acfa-6192a149e217
md"""
```math
u(t_0) \approx u(t) + \left[\frac{\partial u}{\partial t}(t)\right](t_0-t)
```
"""

# ╔═╡ 8e0a8dd2-a1b9-4d6a-be37-e20ab0a5daa1
md"""
```math
\dfrac{u(t_0) - u(t)}{-\Delta t} \approx \left[\frac{\partial u}{\partial t}(t)\right]
```
"""

# ╔═╡ 0c44559c-5cad-4e12-a7f0-3e25a0e6504e
md"""
```math
\frac{\partial u}{\partial t}(t) \approx \dfrac{u(t) - u(t_0)}{\Delta t}
```
"""

# ╔═╡ dec90938-ed7d-4d97-8e54-e009229e05e2
md"""
```math
\rho c_p \dfrac{\partial u}{\partial t}(t,x) - K\dfrac{d^2 u}{dx^2}(t,x) = - \frac{2h(a+b)}{ab}(u(t,x)-u_{ar}), \quad x\in[0,L].
```
"""

# ╔═╡ 60eb1117-ccfc-44bb-afec-08b1dca4bb82
md"""
```math
\rho c_p \dfrac{u(t,x) - u(t_0,x)}{\Delta t} - K\dfrac{d^2 u}{dx^2}(t,x) = - \frac{2h(a+b)}{ab}(u(t,x)-u_{ar}), \quad x\in[0,L].
```
"""

# ╔═╡ b5f2133a-1f33-4b29-97aa-6825a119f2cb
md"""
```math
\rho c_p \dfrac{u(t,x)}{\Delta t} - K\dfrac{d^2 u}{dx^2}(t,x) + \frac{2h(a+b)}{ab}u(t,x) = \rho c_p \dfrac{ u(t_0,x)}{\Delta t} + \frac{2h(a+b)}{ab}u_{ar}, \quad x\in[0,L].
```
"""

# ╔═╡ 4ea7b8ed-018e-409b-b1a7-c6c42b5ce1f1
md"""
```math
- K\dfrac{d^2 u}{dx^2}(t,x) + \left(\frac{2h(a+b)}{ab} + \dfrac{\rho c_p}{\Delta t}\right)u(t,x) = \rho c_p \dfrac{ u(t_0,x)}{\Delta t} + \frac{2h(a+b)}{ab}u_{ar}, \quad x\in[0,L].
```
"""

# ╔═╡ 1dbebf58-1dd9-4e6b-ae29-f2f8036b69e6


# ╔═╡ 6c405692-afa2-434b-b896-585ff8d3cdd7


# ╔═╡ 7a173950-ac8f-43c9-b5e8-73f19f64e2d0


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

# ╔═╡ babd4072-1dbe-4135-8758-85e167d77176
md"""
### Integração por partes - Caso 1D:
"""

# ╔═╡ 9d22b438-bc0b-4c48-bd22-c2c24e37bcec
md"""
```math
(f(x)g(x))^\prime = f^\prime(x) g(x) + g^\prime(x) f(x)
```
"""

# ╔═╡ 6a39d02e-6c9a-4ce0-b5fe-d9a482dfcc3c
md"""
```math
\int_\Omega (f(x)g(x))^\prime \, dx = \int_\Omega f^\prime(x) g(x)\, dx  + \int_\Omega g^\prime(x) f(x)\, dx 
```
"""

# ╔═╡ 7416dca7-da50-4c10-bce5-baec0f59e806
md"""
```math
\left[f(x)g(x)\right]_a^b = f(b)g(b) - f(a)g(a) = \int_\Omega f^\prime(x) g(x)\, dx  + \int_\Omega g^\prime(x) f(x)\, dx 
```
"""

# ╔═╡ 8006fc1d-8ee4-4f4c-8068-f41804845951
md"""
```math
\int_\Omega f^\prime(x) g(x)\, dx = \left[f(x)g(x)\right]_a^b - \int_\Omega g^\prime(x) f(x)\, dx 
```
"""

# ╔═╡ dd826ffb-4e47-45fd-9447-65e1c97739b7
md"""
```math
\int_{0}^{2}\frac{d^2 u}{dx^2}v\, dx = \int_{0}^{2}f^\prime(x) g(x)\, dx, \text{com } f(x) = \frac{d u}{dx} \text{ e } g(x) = v(x).
```
"""

# ╔═╡ 2ad6ce6e-a3f1-4e22-bd5b-3ed10e674f81
md"""
```math
\int_{0}^{2}\frac{d^2 u}{dx^2}v\, dx = \left[\frac{d u}{dx}v\right]_0^2 - \int_{0}^{2}  \frac{d u}{dx} \frac{d v}{dx}\, dx 
```
"""

# ╔═╡ 53e3812f-eb76-43a5-9fa6-ae142ef5d451
md"""
### Integração por partes - Caso 2D:
"""

# ╔═╡ bf2ee39f-0a7c-4934-a744-7666664333ca
md"""
```math
\nabla f = \left[\frac{\partial f}{\partial x}, \frac{\partial f}{\partial y}\right]^T \quad \mathbf{g} = [g_x,g_y]^T
```
"""

# ╔═╡ 86a5c91f-03d8-409f-8257-4a032a3ff700
md"""
```math
\textrm{div}(f\mathbf{g}) = \frac{\partial}{\partial x}(fg_x) + \frac{\partial}{\partial y}(fg_y)
```
"""

# ╔═╡ 38889cea-d148-4d28-90a0-2cebadde9db9
md"""
```math
\textrm{div}(f\mathbf{g}) = \nabla f \cdot \mathbf{g} + f\,\mathrm{div}(\mathbf{g})
```
"""

# ╔═╡ c8b2c305-536e-4276-b511-c89301879b5a
md"""
```math
\nabla f \cdot \mathbf{g} = \frac{\partial f}{\partial x}g_x + \frac{\partial f}{\partial y}g_y
```
"""

# ╔═╡ 05ac8cfb-108c-46fb-8a77-9badc474a413
md"""
```math
\int\limits_\Omega \textrm{div}(f\mathbf{g}) \, d\mathbf{x} = \int\limits_\Omega\nabla f \cdot \mathbf{g} \, d\mathbf{x} + \int\limits_\Omega f\,\mathrm{div}(\mathbf{g}) \, d\mathbf{x}
```
"""

# ╔═╡ 25aa7759-5b68-4ff7-8601-2c2554961618
md"""
#### Teorema da divergência (Gauss)
"""

# ╔═╡ 95e05bfb-8a75-400d-8743-7f07722092ba
md"""
```math
\int\limits_\Omega \textrm{div}(\mathbf{F}(\mathbf{x})) \, d\mathbf{x} = \int\limits_{\partial\Omega} \mathbf{F}(\mathbf{x})\cdot \mathbf{n} \, ds 
```
"""

# ╔═╡ e2e3b6b7-0bc5-4d1c-abc4-32f1249f9a97
md"""
```math
\int\limits_{\partial\Omega} (f\mathbf{g})\cdot \mathbf{n} \, ds = \int\limits_\Omega\nabla f \cdot \mathbf{g} \, d\mathbf{x} + \int\limits_\Omega f\,\mathrm{div}(\mathbf{g}) \, d\mathbf{x}
```
"""

# ╔═╡ a569582b-c224-400d-86d5-a6812113da9c
md"""
```math
K\int\limits_\Omega \Delta uv \, d\mathbf{x} = K\int\limits_\Omega \mathrm{div}(\nabla u)v \, d\mathbf{x}
```
"""

# ╔═╡ 77aca701-3b74-4d40-9270-a1625007e6c3
md"""
```math
K\int\limits_\Omega \Delta uv \, d\mathbf{x} = -K\int\limits_\Omega \nabla u \cdot \nabla v \, d\mathbf{x} + K \int\limits_{\partial \Omega} (v\nabla u) \cdot \mathbf{n} \, ds
```
"""

# ╔═╡ e81b219f-37a9-4943-8a64-b00c59f8a2db
md"""
```math
\int\limits_\Omega K\left(\dfrac{\partial^2u}{\partial x^2} + \dfrac{\partial^2u}{\partial y^2}\right)v \, d\mathbf{x}= \int\limits_\Omega\dfrac{2h(a+b)}{ab}(u-u_{ar})v \, d\mathbf{x}
```
"""

# ╔═╡ 6bb5f954-a485-42c8-94ef-721a9fd8431d
md"""
### Dedução do modelo 2D
"""

# ╔═╡ e96c6227-24e1-4ec7-972c-485b81ce7f56
md"""
Em um elemento infinitesimal de dimensões $\Delta x\times\Delta y$ o fluxo de calor na superfície interna da placa será dado por
```math
2\left(K H\Delta y \frac{\partial u}{\partial x} + 
K H\Delta x \frac{\partial u}{\partial y}\right)
```
"""

# ╔═╡ a2a36bbd-96fa-4ae5-a742-9341cb979257
md"""
```math
Q = H\int_{\partial E} K\nabla u\cdot \mathbf{n} \, ds = HK\int_{E} \mathrm{div}(\nabla u) \, d\mathbf{x}
```
"""

# ╔═╡ 0bc83066-36be-4b5d-8743-78a3a15ca491
md"""
```math
K\int_{E} \mathrm{div}(\nabla u) \, d\mathbf{x} = \int_{E}\frac{2h}{H}(u-u_{ar}) \, d\mathbf{x}
```
"""

# ╔═╡ 7e0a2565-4b5a-49a5-9ef2-6114a96aac49
md"""
### Princípio da localização
"""

# ╔═╡ 62acd2fb-24af-4c72-aa74-650d9a28e390
md"""
```math
K\mathrm{div}(\nabla u) = \frac{2h}{H}(u-u_{ar}) \quad \forall \mathbf{x}\in\Omega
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
# ╠═fa8023f7-6194-4397-8014-905903be4b33
# ╠═d3a37879-ca21-433c-9719-7b29f4802266
# ╟─1662a48f-5c67-40e5-bfdf-68534dd6ab0d
# ╟─80edd019-dbad-4758-be42-23b35409c1c2
# ╟─27f7f34c-d41a-4526-8fd5-a63917c003eb
# ╟─67f61b34-d1de-43f3-9c26-ea591b9f13f7
# ╟─7fffe0f4-d9b9-4730-840c-5e343cb8ead8
# ╠═cd1eb323-b165-4f01-9bca-580da7c708cf
# ╟─489261fe-893c-4741-9fd3-3d5b217e1b54
# ╟─28427c58-b54f-4d43-8a2b-910e5da933b7
# ╟─ad958a38-6194-4d78-a145-0fd0f7a5fcf8
# ╟─a4f81c54-9f45-4fc0-8260-c9083c14b4c7
# ╠═bc2b3e35-b09c-4744-aed2-829a005eca22
# ╠═e9c07d16-2a44-4da5-b79a-25beb2abf4c2
# ╠═d335bc35-84b8-4bdd-a505-a5fe750b3d9c
# ╠═11f994f1-d8fc-4328-97f1-ea2e7619e353
# ╠═970af7c6-eb47-4204-acfa-6192a149e217
# ╠═8e0a8dd2-a1b9-4d6a-be37-e20ab0a5daa1
# ╠═0c44559c-5cad-4e12-a7f0-3e25a0e6504e
# ╠═dec90938-ed7d-4d97-8e54-e009229e05e2
# ╟─60eb1117-ccfc-44bb-afec-08b1dca4bb82
# ╟─b5f2133a-1f33-4b29-97aa-6825a119f2cb
# ╠═4ea7b8ed-018e-409b-b1a7-c6c42b5ce1f1
# ╟─1dbebf58-1dd9-4e6b-ae29-f2f8036b69e6
# ╟─6c405692-afa2-434b-b896-585ff8d3cdd7
# ╟─7a173950-ac8f-43c9-b5e8-73f19f64e2d0
# ╟─938a1d70-ec4c-4485-a351-77aa2f1ac298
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
# ╟─babd4072-1dbe-4135-8758-85e167d77176
# ╠═9d22b438-bc0b-4c48-bd22-c2c24e37bcec
# ╠═6a39d02e-6c9a-4ce0-b5fe-d9a482dfcc3c
# ╠═7416dca7-da50-4c10-bce5-baec0f59e806
# ╠═8006fc1d-8ee4-4f4c-8068-f41804845951
# ╠═dd826ffb-4e47-45fd-9447-65e1c97739b7
# ╠═2ad6ce6e-a3f1-4e22-bd5b-3ed10e674f81
# ╟─53e3812f-eb76-43a5-9fa6-ae142ef5d451
# ╠═bf2ee39f-0a7c-4934-a744-7666664333ca
# ╠═86a5c91f-03d8-409f-8257-4a032a3ff700
# ╠═38889cea-d148-4d28-90a0-2cebadde9db9
# ╠═c8b2c305-536e-4276-b511-c89301879b5a
# ╠═05ac8cfb-108c-46fb-8a77-9badc474a413
# ╟─25aa7759-5b68-4ff7-8601-2c2554961618
# ╠═95e05bfb-8a75-400d-8743-7f07722092ba
# ╠═e2e3b6b7-0bc5-4d1c-abc4-32f1249f9a97
# ╠═a569582b-c224-400d-86d5-a6812113da9c
# ╠═77aca701-3b74-4d40-9270-a1625007e6c3
# ╠═e81b219f-37a9-4943-8a64-b00c59f8a2db
# ╟─6bb5f954-a485-42c8-94ef-721a9fd8431d
# ╠═e96c6227-24e1-4ec7-972c-485b81ce7f56
# ╠═a2a36bbd-96fa-4ae5-a742-9341cb979257
# ╠═0bc83066-36be-4b5d-8743-78a3a15ca491
# ╠═7e0a2565-4b5a-49a5-9ef2-6114a96aac49
# ╠═62acd2fb-24af-4c72-aa74-650d9a28e390
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
