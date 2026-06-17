# Quy trình thiết kế với AutoCAD MCP

## Luồng tổng thể

```
Khảo sát → Tính toán → Layout AutoCAD → String/SLD → Chi tiết → BOM → Nghiệm thu
                     │
               AutoCAD MCP (puran-water/autocad-mcp)
                     │
              ┌──────┴──────┐
              │             │
        File IPC        ezdxf
     (AutoCAD LT)   (headless DXF)
```

## Các bước chi tiết

### 1. Tạo dự án mới

```bash
./tools/new-project.sh "Nhà ông An" "123 Lê Lợi, Q.1" "Ông Nguyễn Văn An"
```

### 2. Khảo sát

- Chụp ảnh mái, tủ điện, vị trí inverter
- Ghi nhận kích thước mái, vật cản
- Lưu vào `projects/du-an-xxx/01_khao-sat/`

### 3. Tính toán sơ bộ

- Tính số module, công suất, chọn inverter
- Kiểm tra Voc/Vmp theo RULES.md
- Lưu bảng tính vào `02_thiet-ke/tinh-toan/`

### 4. Layout AutoCAD (qua MCP)

Chạy workflow mẫu: `mcp/workflows/layout-mai.md`

```bash
# Headless (Linux): tạo DXF từ script
python mcp/scripts/generate-layout.py --cols 10 --rows 4 --output layout.dxf

# Với AutoCAD LT (Windows): dùng MCP tools
# Xem mcp/workflows/layout-mai.md
```

### 5. Sơ đồ string & SLD

Vẽ sơ đồ đấu nối string và sơ đồ đơn tuyến.

### 6. BOM

Tổng hợp vật tư từ layout (số module, rail, kẹp, cáp, CB...).

### 7. Nghiệm thu

Lưu hồ sơ as-built vào `04_nghiem-thu/ho-so-as-built/`.

## Công cụ MCP chính dùng trong thiết kế

| Tool | Mục đích |
|------|----------|
| `drawing` | Tạo/mở/lưu bản vẽ |
| `entity` | Vẽ đường bao mái, module, kích thước |
| `layer` | Quản lý layer theo tiêu chuẩn |
| `block` | Chèn module PV, inverter, CB, ký hiệu |
| `annotation` | Ghi chú, kích thước, nhãn string |
| `view` | Zoom, chụp màn hình kiểm tra |
| `system` | Kiểm tra trạng thái, chạy AutoLISP |
