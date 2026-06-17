# Khoảng cách hàng module, bóng che và góc nghiêng

## Mục tiêu

Thiết kế khoảng cách giữa các hàng module để hàng phía trước không đổ bóng lên hàng phía sau trong khung giờ phát điện quan trọng.

## Công thức cơ bản

```text
D = H / tan(α)
```

Trong đó:

- `H`: chiều cao hình chiếu đứng của hàng module hoặc phần nhô gây bóng.
- `α`: góc cao mặt trời tại thời điểm cần tránh bóng.
- `D`: khoảng cách tối thiểu theo mặt phẳng ngang giữa hai hàng.

## Kinh nghiệm áp dụng nhanh ở Việt Nam

- Mái tôn có sẵn độ dốc tốt: ưu tiên lắp song song mái để giảm khung, giảm tải gió và giảm bóng đổ giữa hàng.
- Mái bằng cần dựng góc: kiểm tra bóng đổ vào mùa đông, đặc biệt khung giờ 9h–15h.
- Nếu chưa có mô phỏng chi tiết, lấy sơ bộ `D >= 2 × H`, sau đó kiểm tra lại bằng PVsyst/Helioscope hoặc tính hình học theo vị trí công trình.

## Góc nghiêng tham khảo

- Miền Bắc: 20–25° nếu tối ưu sản lượng năm; mái tôn công nghiệp thường theo độ dốc mái thực tế.
- Miền Trung: 10–15°.
- Miền Nam: 5–10°.

## Checklist

- [ ] Xác định hướng mái và góc nghiêng thực tế.
- [ ] Đánh dấu vật cản: cột thu sét, bồn nước, tường chắn, máy nước nóng, cây.
- [ ] Kiểm tra bóng che tối thiểu trong khung 9h–15h.
- [ ] Với mái bằng, tính/kiểm tra khoảng cách giữa các hàng module.
- [ ] Ghi khoảng cách hàng và góc nghiêng vào bản vẽ layout.
