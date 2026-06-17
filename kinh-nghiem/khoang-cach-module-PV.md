# Kinh Nghiệm Thiết Kế: Khoảng Cách Giữa Các Khung Module PV

> **Nguồn:** Tổng hợp từ hướng dẫn lắp đặt TCL Solar, LONGi, JinkoSolar, JA Solar, Trina Solar  
> **Cập nhật:** 04/2026

-----

## 1. Quy Định Khoảng Cách Tối Thiểu Theo Nhà Sản Xuất

|Nhà sản xuất|Khoảng cách tối thiểu|Ghi chú                                                |
|------------|---------------------|-------------------------------------------------------|
|TCL Solar   |≥ 10 mm              |Tiêu chuẩn khoảng cách giữa các khung module liền kề   |
|LONGi       |≥ 10 mm              |Hướng dẫn lắp đặt: không được nhỏ hơn 10 mm            |
|JinkoSolar  |≥ 10 mm              |Tài liệu lắp đặt toàn cầu: tối thiểu 10 mm             |
|JA Solar    |10 mm                |Khuyến nghị/quy định 10 mm (module kính đơn & kính kép)|
|Trina Solar |≥ 5 mm               |Dòng Vertex; hệ thống tracker theo nhà cung cấp tracker|


> ⚠️ **Khuyến nghị thiết kế:** Luôn dùng **10 mm** làm giá trị chuẩn, bất kể nhà sản xuất — để có biên an toàn đủ cho giãn nở nhiệt và dung sai lắp đặt.

-----

## 2. Tại Sao Bắt Buộc Phải Có Khoảng Cách?

### Nguyên nhân gốc rễ: Giãn nở nhiệt của khung nhôm

Khung nhôm **giãn nở khi nóng**. Nếu không có khe hở, các khung sẽ va chạm nhau → gây hư hỏng tích lũy theo thời gian.

### Tính toán giãn nở điển hình (TCL Solar, cạnh ngắn L = 1134 mm)

```
ΔL = L × α × ΔT

Trong đó:
  L  = 1134 mm          (chiều dài ban đầu)
  α  = 23.1 × 10⁻⁶ /°C  (hệ số giãn nở nhiệt tuyến tính nhôm)
  ΔT = 40°C             (từ 20°C → 60°C)

→ ΔL = 1134 × 23.1×10⁻⁶ × 40 ≈ +1.050 mm mỗi bên
```

**Kết luận:**

- Tấm pin dài 2 m: giãn nở **~4–6 mm** khi từ 20°C → 60°C
- Khe hở 10 mm đủ để hấp thụ giãn nở + dung sai lắp đặt
- Khe hở 0 mm → tích lũy nén → hư hỏng

-----

## 3. Cơ Chế Phá Hủy Khi Không Có Khoảng Cách

Khi khung giãn nở mà không có khe hở, khung **đẩy vào mép kính** → tạo lực nén (F) lên kính.

### Ứng suất điển hình lên mép kính

|Dải nhiệt độ   |ΔT      |Ứng suất nén điển hình|
|---------------|--------|----------------------|
|20°C → 40°C    |20°C    |~3 – 6 MPa            |
|**20°C → 60°C**|**40°C**|**~6 – 12 MPa**       |
|20°C → 80°C    |60°C    |~9 – 18 MPa           |


> *Ứng suất thực tế phụ thuộc vào độ dày kính, độ cứng khung, kích thước tấm pin và điều kiện lắp đặt.*

### 4 dạng hư hỏng xảy ra (lặp lại mỗi ngày nếu không có khe hở)

|Dạng hư hỏng   |Mô tả                                          |
|---------------|-----------------------------------------------|
|🔧 Nứt khung    |Khung bị nứt hoặc biến dạng do lực nén tích lũy|
|🔲 Vỡ kính      |Ứng suất nén gây nứt vỡ kính bảo vệ            |
|⚡ Vi nứt tế bào|Các vết nứt nhỏ làm giảm công suất và sản lượng|
|💧 Nước xâm nhập|Kính nứt → nước thoát kém → ăn mòn, tích tụ ẩm |

-----

## 4. So Sánh Đúng / Sai Trực Quan

### ✅ ĐÚNG — Có khoảng cách 10 mm

|Điều kiện|Tình trạng                                                 |
|---------|-----------------------------------------------------------|
|20°C     |Các tấm không chạm vào nhau, không áp lực sang tấm bên cạnh|
|60°C     |Độ giãn nở ~2 mm tổng cộng — vẫn trong khe hở an toàn ✅    |

### ❌ SAI — Không có khoảng cách

|Điều kiện|Tình trạng                                                |
|---------|----------------------------------------------------------|
|20°C     |Khung chạm vào nhau, nhưng chưa gây vấn đề ngay           |
|60°C     |Độ giãn nở tổng ~2 mm → **không có chỗ thoát → HƯ HỎNG** ❌|

-----

## 5. Checklist Thiết Kế & Lắp Đặt

- [ ] **Khe hở giữa các module liền kề ≥ 10 mm** (áp dụng cả chiều ngang lẫn chiều dọc nếu có)
- [ ] Kiểm tra khe hở sau khi siết bu-lông kẹp cuối — khung dễ bị đẩy lại khi siết
- [ ] Với hệ thống tracker: xác nhận khoảng cách do nhà cung cấp tracker quy định (có thể > 10 mm)
- [ ] Với Trina Vertex: tối thiểu 5 mm theo datasheet, nhưng **khuyến nghị dùng 10 mm** để đồng bộ chuẩn công trình
- [ ] Ghi nhận khoảng cách thực tế vào biên bản nghiệm thu lắp đặt

-----

## 6. Lưu Ý Kỹ Thuật Bổ Sung

- **Hệ số giãn nở nhiệt nhôm:** α = 23.1 × 10⁻⁶ /°C — đây là giá trị tuyến tính chuẩn, dùng cho mọi tính toán khe hở khung nhôm anodized
- **Nhiệt độ vận hành thực tế:** Module pin mặt trời thường đạt 60–70°C vào mùa hè, một số vùng khí hậu nóng có thể lên 80°C → khe hở 10 mm vẫn an toàn
- **Tiêu chuẩn kiểm nghiệm tham chiếu:** IEC 61215 (từ 20°C đến 60°C)
- **Áp dụng cho cả kính đơn và kính hai mặt (bifacial)** — không có ngoại lệ theo loại module

-----

*Tài liệu tổng hợp nội bộ — dùng cho thiết kế và nghiệm thu hệ thống điện mặt trời áp mái và mặt đất.*