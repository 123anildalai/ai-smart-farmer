from __future__ import annotations

from dataclasses import dataclass
from io import BytesIO

from PIL import Image, ImageOps, ImageStat, UnidentifiedImageError


@dataclass(frozen=True)
class ImageStats:
    width: int
    height: int
    mean_r: float
    mean_g: float
    mean_b: float
    brightness: float
    green_ratio: float
    red_ratio: float
    blue_ratio: float
    contrast: float


def load_image_stats(image_bytes: bytes) -> ImageStats:
    """Load an uploaded image and extract a few lightweight color stats."""
    try:
        with Image.open(BytesIO(image_bytes)) as source:
            image = ImageOps.exif_transpose(source).convert("RGB")
            image = image.resize((160, 160))
            stat = ImageStat.Stat(image)
    except UnidentifiedImageError as exc:
        raise ValueError("Unsupported image format") from exc

    mean_r, mean_g, mean_b = stat.mean
    brightness = (mean_r + mean_g + mean_b) / 3.0
    total = max(mean_r + mean_g + mean_b, 1.0)
    contrast = sum(stat.stddev) / 3.0

    return ImageStats(
        width=image.width,
        height=image.height,
        mean_r=mean_r,
        mean_g=mean_g,
        mean_b=mean_b,
        brightness=brightness,
        green_ratio=mean_g / total,
        red_ratio=mean_r / total,
        blue_ratio=mean_b / total,
        contrast=contrast,
    )
