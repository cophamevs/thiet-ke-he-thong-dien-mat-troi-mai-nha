# Block Library — Thiết bị điện mặt trời

## Module PV

| File | Mô tả |
|------|-------|
| `module-210x105.dwg` | Module 210x105mm (210 cell, 2 mặt kính) |
| `module-172x113.dwg` | Module 172x113mm (144 cell) |
| `module-166x99.dwg` | Module 166x99mm (120 cell) |
| `module-halfcut.dwg` | Half-cut cell representation |

## Inverter

| File | Mô tả |
|------|-------|
| `inv-string.dwg` | String inverter |
| `inv-micro.dwg` | Micro inverter |
| `inv-optimizer.dwg` | Power optimizer |

## Thiết bị điện

| File | Mô tả |
|------|-------|
| `CB-DC.dwg` | CB DC |
| `CB-AC.dwg` | CB AC |
| `fuse-PV.dwg` | Fuse PV |
| `SPD-DC.dwg` | SPD DC |
| `SPD-AC.dwg` | SPD AC |
| `cong-tac-dao-nguon.dwg` | Chuyển mạch đảo nguồn |
| `diem-dau-noi.dwg` | Điểm đấu nối |
| `tiep-dia.dwg` | Ký hiệu tiếp địa |

## Cáp

| File | Mô tả |
|------|-------|
| `cap-DC.dwg` | Tuyến cáp DC |
| `cap-AC.dwg` | Tuyến cáp AC |
| `cap-GND.dwg` | Dây tiếp địa |
| `ong-cap.dwg` | Ống đi cáp |

## Kết cấu

| File | Mô tả |
|------|-------|
| `rail.dwg` | Rail nhôm |
| `clip.dwg` | Kẹp giữa module |
| `end-clip.dwg` | Kẹp đầu module |
| `chan-thep.dwg` | Chân thép V / C |
| `tam-be-tong.dwg` | Đối trọng bê tông |

## Cách dùng

Qua AutoCAD MCP:
```
block(operation="insert", name="module-210x105", position=[0,0], scale=1, rotation=0)
```
