# Cáp DC, sụt áp và bảo vệ chuỗi PV

## Cáp DC

- Dùng cáp solar chuyên dụng PV1-F hoặc tương đương, đạt IEC 62930.
- Chọn tiết diện theo dòng string, chiều dài tuyến cáp, nhiệt độ môi trường và phương pháp đi cáp.
- Thực tế thường dùng:
  - 4 mm²: string dòng <= 15 A, tuyến không quá dài.
  - 6 mm²: dòng cao hơn hoặc tuyến dài.
  - 10 mm² trở lên: tuyến gom từ combiner box hoặc dòng lớn.

## Công thức sụt áp DC

```text
Vdrop = (2 × L × ρ × I) / A
```

Trong đó:

- `L`: chiều dài cáp một chiều, đơn vị m.
- `ρ`: điện trở suất đồng, lấy 0.0172 Ω·mm²/m tại 20°C.
- `I`: dòng làm việc của string, thường dùng Imp hoặc dòng thiết kế.
- `A`: tiết diện cáp, mm².

Yêu cầu thiết kế:

- Sụt áp DC <= 1% Vmp_string.
- Tổng sụt áp DC + AC <= 3%.

## Bảo vệ chuỗi PV

- CB/fuse DC phải đúng điện áp DC hệ thống: 600 V / 1000 V / 1500 V tùy inverter.
- Dòng bảo vệ chọn theo Isc module, số string song song và yêu cầu datasheet.
- Với module dòng cao, không chọn CB quá sát Isc vì dễ trip nhầm khi bức xạ cao.
- SPD DC đặt tại combiner box hoặc gần inverter theo thiết kế tuyến cáp.

## Connector MC4

- Không trộn MC4 khác hãng nếu chưa xác nhận tương thích.
- Siết đúng torque theo datasheet.
- Sau lắp nên kiểm tra kéo cơ khí và điện trở tiếp xúc.

## Checklist

- [ ] Có datasheet module để lấy Voc, Vmp, Isc, Imp.
- [ ] Có chiều dài tuyến cáp DC từng string.
- [ ] Tính sụt áp DC và ghi kết quả.
- [ ] CB/fuse DC đúng dòng và đúng điện áp DC.
- [ ] Có SPD DC phù hợp.
- [ ] Cáp được cố định, tránh cạnh sắc, tránh nước đọng, tránh kẹp dưới khung.
