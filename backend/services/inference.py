from __future__ import annotations

from typing import Any

from .image_utils import ImageStats


def _clamp(value: float, minimum: float, maximum: float) -> float:
    return max(minimum, min(maximum, value))


def _plant_profile(name: str) -> dict[str, Any]:
    profiles = {
        "Spinach": {
            "care": {
                "water": "Regular light watering",
                "sunlight": "3-5 hours",
                "growth_days": 35,
            }
        },
        "Rice": {
            "care": {
                "water": "High water level",
                "sunlight": "6-8 hours",
                "growth_days": 120,
            }
        },
        "Wheat": {
            "care": {
                "water": "Moderate watering",
                "sunlight": "6-8 hours",
                "growth_days": 110,
            }
        },
        "Tomato": {
            "care": {
                "water": "Medium watering",
                "sunlight": "6-8 hours",
                "growth_days": 75,
            }
        },
        "Chilli": {
            "care": {
                "water": "Moderate watering",
                "sunlight": "6-8 hours",
                "growth_days": 90,
            }
        },
        "Mint": {
            "care": {
                "water": "Keep soil moist",
                "sunlight": "3-4 hours",
                "growth_days": 60,
            }
        },
        "Maize": {
            "care": {
                "water": "Moderate watering",
                "sunlight": "6-8 hours",
                "growth_days": 100,
            }
        },
    }

    return {
        "plant_name": name,
        "care": profiles[name]["care"],
    }


def predict_plant(stats: ImageStats) -> dict[str, Any]:
    """Return a lightweight plant prediction based on dominant colors.

    This is a deterministic heuristic placeholder until a trained model is
    connected. It keeps the app functional on Render with the expected JSON
    shape.
    """
    green_score = stats.mean_g - max(stats.mean_r, stats.mean_b)
    red_score = stats.mean_r - max(stats.mean_g, stats.mean_b)
    blue_score = stats.mean_b - max(stats.mean_r, stats.mean_g)

    if green_score > 24:
        plant_name = "Spinach" if stats.brightness >= 145 else "Rice" if stats.brightness >= 105 else "Wheat"
    elif red_score > 18:
        plant_name = "Tomato" if stats.brightness >= 110 else "Chilli"
    elif blue_score > 18:
        plant_name = "Mint"
    else:
        plant_name = "Maize" if stats.brightness >= 120 else "Wheat"

    confidence = _clamp(
        58.0
        + abs(green_score) * 0.35
        + stats.green_ratio * 18.0
        + min(stats.contrast, 60.0) * 0.15,
        55.0,
        98.0,
    )

    result = _plant_profile(plant_name)
    result["confidence"] = round(confidence, 1)
    return result


def detect_disease(stats: ImageStats) -> dict[str, Any]:
    """Return a lightweight disease assessment based on simple image stats."""
    if stats.green_ratio >= 0.36 and stats.brightness >= 100 and stats.contrast <= 42:
        return {
            "disease": "Healthy",
            "severity": "Low",
            "treatment": "No treatment needed. Keep regular watering and sunlight.",
        }

    if stats.brightness >= 175 and stats.red_ratio > stats.green_ratio:
        return {
            "disease": "Sun Scorch",
            "severity": "Medium",
            "treatment": "Move the plant to partial shade and water in the early morning.",
        }

    if stats.green_ratio <= 0.30:
        return {
            "disease": "Nutrient Deficiency",
            "severity": "High",
            "treatment": "Add balanced fertilizer and improve soil health.",
        }

    if stats.contrast >= 45 and stats.brightness <= 120:
        return {
            "disease": "Leaf Blight",
            "severity": "High",
            "treatment": "Remove affected leaves and use a suitable fungicide.",
        }

    return {
        "disease": "Early Blight",
        "severity": "Medium",
        "treatment": "Inspect leaves, prune damaged areas, and keep foliage dry.",
    }
