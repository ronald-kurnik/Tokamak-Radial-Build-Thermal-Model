# Tokamak Radial Build Thermal Model

One-dimensional radial temperature profile from the plasma-facing first wall through the blanket, shield, thermal intercept, and superconducting magnet region.

## Layer Build (plasma → outward)
| Layer                  | Thickness | Role                              |
|------------------------|-----------|-----------------------------------|
| First wall             | 1.5 cm    | Plasma heat flux                  |
| Blanket                | 60 cm     | Neutron heating + tritium breeding|
| Shield                 | 40 cm     | Additional neutron attenuation    |
| Thermal intercept      | 10 cm     | Staged cooling                    |
| Magnet region          | 50 cm     | HTS coils at ~20 K                |

Total radial build ≈ 1.6 m (consistent with compact high-field tokamak scale).

## Heat Sources and Sinks
- Plasma surface flux: 0.3–0.5 MW/m²
- Volumetric nuclear heating in blanket and shield
- Distributed volumetric cooling sinks inside blanket and shield (representing internal coolant channels)
- Strong cooling in thermal intercept
- Magnet region cooled to 20 K helium

## Temperature Profile
Hot first wall → nearly flat actively-cooled blanket and shield → sharp drop at thermal intercept → cryogenic magnet region.

![Tokamak_Radial_Build_Thermal_Model](Tokamak_Radial_Build_Thermal_Model.png)

*Placeholder: line plot of temperature (K) versus distance from plasma face (cm), with layer boundaries marked.*

## Design Insight
Most fusion power is removed inside the blanket/shield. Only a small residual heat load reaches the magnets. The thermal intercept provides the final temperature step-down that protects the superconducting coils.
