# Wireless Channel Path-Loss Modeling (MATLAB)

MATLAB implementation of large-scale fading path-loss models.

## Models Implemented

### 1. Free-Space Path Loss (`PL_free.m`)
Models signal attenuation in an unobstructed line-of-sight environment as a function of carrier frequency ($f_c$), distance ($d$), and transmit/receive antenna gains ($G_t, G_r$):

$$PL_F(d)\,[\text{dB}] = -10\log_{10}\left(\frac{G_t G_r \lambda^2}{(4\pi d)^2}\right)$$

### 2. Log-Distance Path Loss (`PL_logdist_or_norm.m`)
Generalizes path loss across different propagation environments using a reference distance ($d_0$) and a path-loss exponent ($n$):

$$PL_{LD}(d)\,[\text{dB}] = PL_F(d_0) + 10n\log_{10}\left(\frac{d}{d_0}\right)$$

| Environment | Path Loss Exponent ($n$) |
| :--- | :---: |
| Free space | 2 |
| Urban area cellular radio | 2.7 – 3.5 |
| Shadowed urban cellular radio | 3 – 5 |
| In-building line-of-sight | 1.6 – 1.8 |
| Obstructed in-building | 4 – 6 |
| Obstructed in factories | 2 – 3 |

## Simulation Parameters (`main_path_loss.m`)
* **Carrier Frequency ($f_c$):** $1.5\text{ GHz}$ ($1500\text{ MHz}$)
* **Reference Distance ($d_0$):** $100\text{ m}$
* **Distance Range ($d$):** $1\text{ m}$ to $1000\text{ m}$ (step: $20\text{ m}$)
* **Antenna Gains:** $(G_t, G_r) \in \{(1, 1),\; (1, 0.5),\; (0.5, 0.5)\}$
* **Path-Loss Exponents:** $n \in \{2, 3, 6\}$
