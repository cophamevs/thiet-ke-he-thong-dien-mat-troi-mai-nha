#!/bin/bash
# new-project.sh — Tạo dự án mới từ template
# Usage: ./tools/new-project.sh "Tên Dự Án" "Địa chỉ" "Chủ đầu tư"

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 \"Ten Du An\" [\"Dia chi\"] [\"Chu dau tu\"]"
  exit 1
fi

PROJECT_NAME="$1"
ADDRESS="${2:-}"
OWNER="${3:-}"

# Convert to directory name
DIR_NAME=$(echo "$PROJECT_NAME" | iconv -f utf-8 -t ascii//TRANSLIT 2>/dev/null || echo "$PROJECT_NAME")
DIR_NAME=$(echo "$DIR_NAME" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g; s/^-//; s/-$//')

PROJECT_DIR="projects/$DIR_NAME"

if [ -d "$PROJECT_DIR" ]; then
  echo "Error: Project '$PROJECT_DIR' already exists!"
  exit 1
fi

# Copy template
cp -r projects/template "$PROJECT_DIR"

# Write project README
cat > "$PROJECT_DIR/README.md" << EOF
# $PROJECT_NAME

- **Địa chỉ:** $ADDRESS
- **Chủ đầu tư:** $OWNER
- **Ngày tạo:** $(date +%Y-%m-%d)

## Thông tin dự án

| Mục | Chi tiết |
|-----|----------|
| Công suất DC |  kWp |
| Công suất AC |  kW |
| Số module |  |
| Số inverter |  |
| Loại mái |  |

## Tiến độ

- [ ] Khảo sát
- [ ] Thiết kế cơ sở
- [ ] Thiết kế chi tiết
- [ ] Phê duyệt
- [ ] Thi công
- [ ] Nghiệm thu
EOF

# Register in index
echo "| | [$PROJECT_NAME]($DIR_NAME/) | $ADDRESS | $OWNER | | Đang thiết kế | $DIR_NAME |" >> projects/index.md

echo "✓ Created project: $PROJECT_DIR"
echo "  Next: cd $PROJECT_DIR"
EOF

<｜｜DSML｜｜parameter name="filePath" string="true">/home/citech/thiet-ke-he-thong-dien-mat-troi-mai-nha/tools/new-project.sh