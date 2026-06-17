# Workflow: Vẽ sơ đồ đấu nối String DC

## Mục tiêu

Vẽ sơ đồ đơn giản thể hiện các string PV đấu vào inverter, có CB/SPD bảo vệ.

## Steps

```
drawing(operation="create")

layer(operation="create", name="PV-MODULE", color=2)
layer(operation="create", name="PV-STRING", color=3)
layer(operation="create", name="PV-CABLE-DC", color=1)
layer(operation="create", name="PV-INVERTER", color=5)
layer(operation="create", name="PV-CB-FUSE", color=5)
layer(operation="create", name="PV-ANNO", color=7)

# Vẽ module PV string 1
layer(operation="set_current", name="PV-MODULE")
block(operation="insert", name="module-210x105", position="1000,3000", scale=1, rotation=0)
annotation(operation="create_text", text="String 1", position="1000,3300", height=150)

# Vẽ CB DC
layer(operation="set_current", name="PV-CB-FUSE")
block(operation="insert", name="CB-DC", position="1000,1500", scale=1, rotation=0)

# Vẽ SPD DC
block(operation="insert", name="SPD-DC", position="1000,1000", scale=1, rotation=0)

# Vẽ inverter
layer(operation="set_current", name="PV-INVERTER")
block(operation="insert", name="inv-string", position="3000,2000", scale=1, rotation=0)

# Đường nối
layer(operation="set_current", name="PV-CABLE-DC")
entity(operation="create_line", p1="1000,2800", p2="1000,1700")
entity(operation="create_line", p1="1000,1300", p2="1000,1200")

# Lưu
drawing(operation="save", path="so-do-string.dwg")
```
