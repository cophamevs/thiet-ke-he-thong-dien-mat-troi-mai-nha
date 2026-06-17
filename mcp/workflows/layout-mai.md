# Workflow: Vẽ layout module PV trên mái bằng AutoCAD MCP

## Mục tiêu

Vẽ layout mặt bằng mái với các module PV, inverter, tuyến cáp và kích thước.

## Steps

### 1. Tạo bản vẽ mới

```
drawing(operation="create")
```

### 2. Thiết lập layer

```
layer(operation="create", name="PV-ROOF", color=8)
layer(operation="create", name="PV-MODULE", color=2)
layer(operation="create", name="PV-STRING", color=3)
layer(operation="create", name="PV-CABLE-DC", color=1)
layer(operation="create", name="PV-INVERTER", color=5)
layer(operation="create", name="PV-DIM", color=3)
layer(operation="create", name="PV-TITLE", color=7)
layer(operation="create", name="PV-ANNO", color=7)
```

### 3. Vẽ đường bao mái

```
layer(operation="set_current", name="PV-ROOF")
entity(operation="create_polyline", points=["0,0","10000,0","10000,6000","0,6000","0,0"])
```

### 4. Vật cản trên mái (nếu có)

```
layer(operation="set_current", name="PV-ROOF")
entity(operation="create_rectangle", p1="3000,2000", p2="3500,2500")
# Bồn nước, ống thông gió...
```

### 5. Insert module PV (layout theo string)

```
layer(operation="set_current", name="PV-MODULE")
block(operation="insert", name="module-210x105", position="500,500", scale=1, rotation=0)
# Lặp lại cho các module khác
```

### 6. Vẽ string kết nối

```
layer(operation="set_current", name="PV-STRING")
entity(operation="create_polyline", points=["x1,y1","x2,y2","x3,y3"])
# Vẽ đường nối các module trong cùng string
```

### 7. Vị trí inverter

```
layer(operation="set_current", name="PV-INVERTER")
block(operation="insert", name="inv-string", position="8500,500", scale=1, rotation=0)
```

### 8. Tuyến cáp DC

```
layer(operation="set_current", name="PV-CABLE-DC")
entity(operation="create_polyline", points=["x1,y1","x2,y2","x3,y3"])
```

### 9. Kích thước

```
layer(operation="set_current", name="PV-DIM")
annotation(operation="create_dimension_aligned", p1="0,0", p2="10000,0", position="5000,-500")
annotation(operation="create_dimension_aligned", p1="0,0", p2="0,6000", position="-500,3000")
```

### 10. Chú thích và nhãn string

```
layer(operation="set_current", name="PV-ANNO")
annotation(operation="create_text", text="S1 - 12 x Module 555W", position="1000,5500", height=200)
annotation(operation="create_text", text="S2 - 12 x Module 555W", position="4000,5500", height=200)
```

### 11. Lưu bản vẽ

```
drawing(operation="save", path="D:/projects/du-an-xxx/02_thiet-ke/layout-mai-tam/layout-mai-v1.dwg")
```

### 12. Xem kết quả

```
view(operation="zoom_extents")
view(operation="get_screenshot")
```
