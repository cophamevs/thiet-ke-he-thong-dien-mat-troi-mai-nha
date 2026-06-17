# Thiết kế hệ thống điện mặt trời mái nhà

Kho tài liệu nội bộ CI-Tech cho thiết kế, thi công và nghiệm thu hệ thống điện mặt trời mái nhà tại Việt Nam.

Tích hợp **AutoCAD MCP** ([puran-water/autocad-mcp](https://github.com/puran-water/autocad-mcp)) để vẽ layout, sơ đồ string, SLD bằng AI.

## Cấu trúc

```text
thiet-ke-he-thong-dien-mat-troi-mai-nha/
├── README.md
├── RULES.md                      # Nguyên tắc thiết kế (bắt buộc)
├── kinh-nghiem/                  # Kinh nghiệm thiết kế (tài liệu gốc)
│
├── projects/                     # [HARNESS] Quản lý nhiều dự án
│   ├── template/                 #   Project template (copy cho dự án mới)
│   ├── index.md                  #   Sổ đăng ký dự án
│   └── .gitignore
│
├── shared/                       # [HARNESS] Thư viện dùng chung
│   ├── autocad/
│   │   ├── templates/            #   .dwt AutoCAD templates
│   │   ├── blocks/               #   .dwg blocks (module, inverter, CB...)
│   │   ├── layers/               #   Layer standards
│   │   └── scripts/lisp/         #   AutoLISP scripts
│   ├── symbols/                  #   Ký hiệu điện (tương thích CTO)
│   └── standards/                #   Tiêu chuẩn bản vẽ
│
├── mcp/                          # [HARNESS] AutoCAD MCP Integration
│   ├── autocad-mcp/              #   Git submodule: puran-water/autocad-mcp
│   ├── config/                   #   MCP client configs
│   ├── scripts/                  #   Python + LISP helpers
│   └── workflows/                #   Workflow mẫu (layout, string, SLD)
│
├── tools/                        # [HARNESS] Tiện ích
│   └── new-project.sh            #   Tạo dự án mới từ template
│
└── docs/                         # [HARNESS] Tài liệu hướng dẫn
    ├── workflow.md               #   Quy trình thiết kế với MCP
    └── huong-dan-su-dung.md      #   Hướng dẫn sử dụng harness
```

## Quick Start

```bash
# 1. Tạo dự án mới
./tools/new-project.sh "Nhà ông An" "123 Lê Lợi" "Ông An"
cd projects/nha-ong-an

# 2. Headless DXF (Linux/macOS — không cần AutoCAD)
pip install ezdxf
python ../../mcp/scripts/generate-layout.py --cols 10 --rows 4 --output 02_thiet-ke/layout-mai-tam/layout.dxf

# 3. Với AutoCAD LT (Windows — cần AutoCAD LT 2024+)
# Cài MCP: git clone https://github.com/puran-water/autocad-mcp.git mcp/autocad-mcp
# Load LISP, cấu hình MCP client, dùng workflow trong mcp/workflows/
```

## Nguyên tắc

- Thiết kế phải theo `RULES.md` trước, tài liệu kinh nghiệm dùng để giải thích và kiểm tra chi tiết.
- Dùng template project cho mọi dự án — không tạo thủ công.
- Layer, block, tiêu chuẩn bản vẽ nằm trong `shared/` — không copy vào từng dự án.
