# Hướng dẫn sử dụng Folder Harness

## Cấu trúc tổng quan

```
thiet-ke-he-thong-dien-mat-troi-mai-nha/
├── projects/          # Quản lý nhiều dự án
│   ├── template/      # Template cho dự án mới
│   └── index.md       # Sổ đăng ký dự án
├── shared/            # Thư viện dùng chung
│   └── autocad/       # Blocks, layers, templates AutoCAD
├── mcp/               # Tích hợp AutoCAD MCP
│   ├── workflows/     # Workflow mẫu cho từng loại bản vẽ
│   └── scripts/       # Script AutoLISP & Python hỗ trợ
├── tools/             # Tiện ích dòng lệnh
├── docs/              # Tài liệu hướng dẫn
├── kinh-nghiem/       # Kinh nghiệm thiết kế (existing)
└── RULES.md           # Nguyên tắc thiết kế (existing)
```

## Cách dùng

### Tạo dự án mới

```bash
./tools/new-project.sh "Tên dự án" "Địa chỉ" "Chủ đầu tư"
```

### Chạy headless DXF (Linux/macOS)

```bash
pip install ezdxf
python mcp/scripts/generate-layout.py --cols 12 --rows 5 --output layout.dxf
```

### Dùng AutoCAD MCP (cần Windows + AutoCAD LT 2024+)

1. Clone `puran-water/autocad-mcp` vào `mcp/autocad-mcp/`
2. Load `mcp_dispatch.lsp` vào AutoCAD
3. Cấu hình MCP client (xem `mcp/config/`)
4. Dùng workflow mẫu trong `mcp/workflows/`
