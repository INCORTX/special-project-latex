"""Example chart for the report: training and validation loss, saved as a vector PDF.
Run:  python3 figures/make-example-chart.py   ->  figures/example-chart.pdf
"""
import matplotlib.pyplot as plt
import numpy as np

# Size in inches = the size it will have in the report, so the text is not scaled.
# The template's text width is 5.77 in (A4 minus 1.5 in + 1 in margins); this chart uses 0.8 of it.
WIDTH = 0.8 * 5.77
plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["Times New Roman", "TeX Gyre Termes", "DejaVu Serif"],  # close to the report's Times
    "font.size": 10,          # report text is 12 pt; 9-10 pt suits a figure
    "axes.spines.top": False,
    "axes.spines.right": False,
    "pdf.fonttype": 42,       # embed TrueType fonts (text stays text, searchable)
})

epochs = np.arange(1, 31)
rng = np.random.default_rng(0)
train = 1.6 * np.exp(-epochs / 7) + 0.15 + rng.normal(0, 0.015, epochs.size)
val = 1.6 * np.exp(-epochs / 8) + 0.28 + 0.004 * np.maximum(epochs - 18, 0) ** 1.5 + rng.normal(0, 0.02, epochs.size)

fig, ax = plt.subplots(figsize=(WIDTH, 0.45 * WIDTH))
ax.plot(epochs, train, label="Training")
ax.plot(epochs, val, label="Validation", linestyle="--")
best = int(np.argmin(val))
ax.annotate("best model", xy=(epochs[best], val[best]), xytext=(epochs[best] + 3, val[best] + 0.35),
            arrowprops=dict(arrowstyle="->", lw=0.8))
ax.set_xlabel("Epoch")
ax.set_ylabel("Loss")
ax.legend(frameon=False)
fig.savefig("figures/example-chart.pdf", bbox_inches="tight")   # PDF = vector: sharp at any zoom
print("saved figures/example-chart.pdf")
