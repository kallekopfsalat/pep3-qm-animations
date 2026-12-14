#!/usr/bin/env python3
"""Generate a clean 3D click-cloud textbook figure for 1s, 2s, and 2p_z orbitals."""

from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def sample_1s(rng: np.random.Generator, n_pts: int) -> np.ndarray:
    r = rng.gamma(shape=3.0, scale=0.5, size=n_pts)
    cos_t = rng.uniform(-1.0, 1.0, size=n_pts)
    sin_t = np.sqrt(1.0 - cos_t**2)
    phi = rng.uniform(0.0, 2.0 * np.pi, size=n_pts)
    return np.column_stack([r * sin_t * np.cos(phi), r * sin_t * np.sin(phi), r * cos_t])


def sample_2s(rng: np.random.Generator, n_pts: int) -> tuple[np.ndarray, np.ndarray]:
    pts_list = []
    p_max = 0.20
    while sum(len(c) for c in pts_list) < n_pts:
        cand = rng.uniform(0.0, 16.0, size=n_pts * 3)
        pdf = 0.125 * (cand**2) * ((2.0 - cand) ** 2) * np.exp(-cand)
        acc = cand[rng.uniform(0.0, p_max, size=len(cand)) < pdf]
        pts_list.append(acc)
    r = np.concatenate(pts_list)[:n_pts]
    cos_t = rng.uniform(-1.0, 1.0, size=n_pts)
    sin_t = np.sqrt(1.0 - cos_t**2)
    phi = rng.uniform(0.0, 2.0 * np.pi, size=n_pts)
    pts = np.column_stack([r * sin_t * np.cos(phi), r * sin_t * np.sin(phi), r * cos_t])
    return pts, r


def sample_2pz(rng: np.random.Generator, n_pts: int) -> np.ndarray:
    r = rng.gamma(shape=5.0, scale=1.0, size=n_pts)
    signs = rng.choice([-1.0, 1.0], size=n_pts)
    cos_t = signs * np.cbrt(rng.uniform(0.0, 1.0, size=n_pts))
    sin_t = np.sqrt(1.0 - cos_t**2)
    phi = rng.uniform(0.0, 2.0 * np.pi, size=n_pts)
    return np.column_stack([r * sin_t * np.cos(phi), r * sin_t * np.sin(phi), r * cos_t])


def style_3d_ax(ax, lim: float, title: str, subtitle: str) -> None:
    ax.set_facecolor("#fcfcfc")
    ax.set_xlim(-lim, lim)
    ax.set_ylim(-lim, lim)
    ax.set_zlim(-lim, lim)
    ax.set_box_aspect((1, 1, 1))
    ax.view_init(elev=20, azim=42)

    for axis in (ax.xaxis, ax.yaxis, ax.zaxis):
        axis.set_pane_color((1.0, 1.0, 1.0, 0.0))
        axis.line.set_color((0.0, 0.0, 0.0, 0.0))
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_zticks([])
    ax.grid(False)

    ax_len = lim * 0.96
    ax.plot([-ax_len, ax_len], [0, 0], [0, 0], color="#64748b", lw=0.8, zorder=1)
    ax.plot([0, 0], [-ax_len, ax_len], [0, 0], color="#64748b", lw=0.8, zorder=1)
    ax.plot([0, 0], [0, 0], [-ax_len, ax_len], color="#64748b", lw=0.9, zorder=1)

    ax.text(ax_len * 1.05, 0, 0, "$x$", fontsize=9.0, color="#334155", ha="center", va="center")
    ax.text(0, ax_len * 1.05, 0, "$y$", fontsize=9.0, color="#334155", ha="center", va="center")
    ax.text(0, 0, ax_len * 1.06, "$z$", fontsize=9.0, color="#334155", ha="center", va="center")

    ax.scatter([0], [0], [0], s=18, color="#0f172a", zorder=25)

    ax.set_title(title, fontsize=11.0, fontweight="bold", color="#1a365d", pad=2, y=0.96)
    ax.text2D(0.5, 0.015, subtitle, transform=ax.transAxes, ha="center", va="bottom",
              fontsize=8.8, color="#334155")


def main() -> None:
    rng = np.random.default_rng(42)

    fig = plt.figure(figsize=(11.4, 3.85), dpi=300, facecolor="#fcfcfc")
    plt.subplots_adjust(left=0.0, right=1.0, top=0.93, bottom=0.05, wspace=-0.04)

    # --- Panel 1: 1s ---
    ax1 = fig.add_subplot(1, 3, 1, projection="3d")
    pts_1s = sample_1s(rng, 6500)
    p1 = pts_1s[np.all(np.abs(pts_1s) <= 3.5, axis=1)]
    ax1.scatter(p1[:, 0], p1[:, 1], p1[:, 2], s=2.6, c="#1e4e8c", alpha=0.42, edgecolors="none", depthshade=True)
    style_3d_ax(ax1, 3.6, r"$1s\ (n=1,\, l=0,\, m=0)$", r"kugelsymmetrisch $\cdot\ r_{\max} = 1\,a_0$")

    # --- Panel 2: 2s with clean cutaway showing radial node at r = 2 a_0 ---
    ax2 = fig.add_subplot(1, 3, 2, projection="3d")
    pts_2s, r_2s = sample_2s(rng, 16000)
    # Cut out front-right wedge (x > 0 and y > 0) for outer shell so the inner core and gap are clearly visible
    within = np.all(np.abs(pts_2s) <= 8.5, axis=1)
    cutaway = (pts_2s[:, 0] > 0) & (pts_2s[:, 1] > 0)
    inner = within & (r_2s < 1.95)
    outer = within & (r_2s > 2.05) & (~cutaway)

    p2_out = pts_2s[outer]
    p2_in = pts_2s[inner]
    ax2.scatter(p2_out[:, 0], p2_out[:, 1], p2_out[:, 2], s=2.2, c="#2b6cb0", alpha=0.34, edgecolors="none", depthshade=True)
    ax2.scatter(p2_in[:, 0], p2_in[:, 1], p2_in[:, 2], s=3.4, c="#c92a2a", alpha=0.72, edgecolors="none", depthshade=True)

    # Dashed arcs at r = 2 a_0 around the cutaway
    th_eq = np.linspace(0, 0.5 * np.pi, 60)
    th_vert = np.linspace(0, np.pi, 80)
    ax2.plot(2.0 * np.cos(th_eq), 2.0 * np.sin(th_eq), np.zeros_like(th_eq), color="#b91c1c", ls="--", lw=1.25, alpha=0.95)
    ax2.plot(2.0 * np.sin(th_vert), np.zeros_like(th_vert), 2.0 * np.cos(th_vert), color="#b91c1c", ls="--", lw=1.25, alpha=0.95)
    ax2.plot(np.zeros_like(th_vert), 2.0 * np.sin(th_vert), 2.0 * np.cos(th_vert), color="#b91c1c", ls="--", lw=1.25, alpha=0.95)

    style_3d_ax(ax2, 8.7, r"$2s\ (n=2,\, l=0,\, m=0)$", r"Schnitt: Knotenschale bei $r = 2\,a_0$")
    ax2.text(2.9, 2.9, -2.5, r"$r = 2\,a_0$", fontsize=8.2, color="#b91c1c", fontweight="bold")

    # --- Panel 3: 2p_z with equatorial nodal plane z = 0 ---
    ax3 = fig.add_subplot(1, 3, 3, projection="3d")
    pts_2pz = sample_2pz(rng, 8500)
    p3 = pts_2pz[np.all(np.abs(pts_2pz) <= 8.5, axis=1)]
    up = p3[p3[:, 2] >= 0]
    dn = p3[p3[:, 2] < 0]
    ax3.scatter(up[:, 0], up[:, 1], up[:, 2], s=2.4, c="#1e4e8c", alpha=0.40, edgecolors="none", depthshade=True)
    ax3.scatter(dn[:, 0], dn[:, 1], dn[:, 2], s=2.4, c="#2f855a", alpha=0.40, edgecolors="none", depthshade=True)

    ang = np.linspace(0, 2 * np.pi, 100)
    r_ring = 5.6
    ax3.plot(r_ring * np.cos(ang), r_ring * np.sin(ang), np.zeros_like(ang), color="#b91c1c", ls="--", lw=1.1, alpha=0.85)
    style_3d_ax(ax3, 8.7, r"$2p_z\ (n=2,\, l=1,\, m=0)$", r"Knotenebene bei $z = 0$ ($\theta = \pi/2$)")
    ax3.text(-4.6, 5.2, 0.3, r"$z = 0$", fontsize=8.2, color="#b91c1c", fontweight="bold")

    out_path = Path("kapitel/img/orbitale_3d_klickwolken.png")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out_path, dpi=300, facecolor="#fcfcfc")
    plt.close(fig)
    print(f"Saved {out_path} ({out_path.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
