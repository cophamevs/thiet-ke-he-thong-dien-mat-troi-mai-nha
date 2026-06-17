# Project Template — Thiết kế hệ thống điện mặt trời mái nhà

Dùng template này để tạo dự án mới:

```bash
./tools/new-project.sh "Ten Du An" "Dia chi" "Chu dau tu"
```

## Cấu trúc dự án

```
du-an-xxx/
├── 01_khao-sat/              # Khảo sát hiện trường
│   ├── anh-hien-truong/       # Ảnh chụp mái, tủ điện, vị trí inverter
│   ├── ban-ve-nen/            # CAD nền (mái, mặt bằng, mặt đứng)
│   └── so-do-di-day/          # Sơ đồ tuyến đi cáp dự kiến
├── 02_thiet-ke/               # Thiết kế chi tiết
│   ├── co-so/                 # Layout phương án, tính toán sơ bộ
│   ├── layout-mai-tam/        # Layout module trên mái (AutoCAD .dwg)
│   ├── so-do-string/          # Sơ đồ đấu nối string DC
│   ├── so-do-don-tuyen/       # Sơ đồ nguyên lý đơn tuyến (SLD)
│   ├── chi-tiet-lap-dat/      # Chi tiết lắp đặt (rail, kẹp, tiếp địa)
│   └── tinh-toan/             # Bảng tính PVsyst/HOC/Excel
├── 03_vat-tu/                 # Vật tư thiết bị
│   ├── datasheet/             # Datasheet module, inverter, cáp, CB...
│   └── bang-bom/              # Bảng BOM chi tiết
├── 04_nghiem-thu/             # Nghiệm thu hoàn công
│   ├── bien-ban-do/           # Biên bản đo cách điện, tiếp địa
│   └── ho-so-as-built/        # Hồ sơ as-built (bản vẽ hoàn công)
└── README.md
```

## AutoCAD MCP Workflow

Thiết kế bằng AI qua AutoCAD MCP:

```bash
# Mở file layout
cd 02_thiet-ke/layout-mai-tam
# Dùng MCP để vẽ layout, ký hiệu, chú thích
```

Xem `mcp/workflows/` cho các workflow mẫu.
