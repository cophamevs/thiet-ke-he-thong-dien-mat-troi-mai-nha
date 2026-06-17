# Layer Standards — Thiết kế điện mặt trời mái nhà

## Quy tắc đặt tên layer

Định dạng: `PV-<nhóm>-<chức năng>`

| Layer | Màu | Linetype | Mô tả |
|-------|-----|----------|-------|
| `PV-MODULE` | 2 (Yellow) | Continuous | Đường bao module PV |
| `PV-MODULE-HATCH` | 9 | Continuous | Hatch module PV |
| `PV-STRING` | 3 (Green) | Continuous | Đường nối string DC |
| `PV-STRING-TEXT` | 7 (White) | Continuous | Nhãn string |
| `PV-CABLE-DC` | 1 (Red) | Continuous | Tuyến cáp DC |
| `PV-CABLE-AC` | 4 (Cyan) | Continuous | Tuyến cáp AC |
| `PV-CABLE-GND` | 6 (Magenta) | Dashed | Dây tiếp địa |
| `PV-INVERTER` | 5 (Blue) | Continuous | Vị trí inverter |
| `PV-INVERTER-TEXT` | 7 (White) | Continuous | Nhãn inverter |
| `PV-CB-FUSE` | 5 (Blue) | Continuous | CB / Fuse / SPD |
| `PV-ROOF` | 8 (Gray) | Continuous | Đường bao mái |
| `PV-ROOF-OBST` | 8 (Gray) | Phantom | Vật cản (bồn nước,ống thông gió) |
| `PV-DIM` | 3 (Green) | Continuous | Kích thước |
| `PV-TITLE` | 7 (White) | Continuous | Khung tên, chú thích |
| `PV-BORDER` | 7 (White) | Continuous | Khung bản vẽ |
| `PV-ANNO` | 7 (White) | Continuous | Chú thích chung |

## File AutoCAD

Import file `shared/autocad/layers/PV-layer-standards.dwt` để có sẵn layer standards.
