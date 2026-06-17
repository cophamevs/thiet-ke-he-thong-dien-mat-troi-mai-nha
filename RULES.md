# RULES — Thiết kế hệ thống điện mặt trời mái nhà

## 1. Khảo sát trước thiết kế

- Phải khảo sát loại mái, hướng mái, góc nghiêng, tình trạng kết cấu và xà gồ.
- Phải ghi nhận vật cản gây bóng che: bồn nước, cột thu sét, thông gió, cây, tường, nhà lân cận.
- Phải xác định vị trí inverter, tủ điện, điểm đấu nối và tuyến đi cáp DC/AC trước khi chốt layout.

## 2. Layout module PV

- Khoảng cách giữa các module liền kề: tối thiểu 10 mm.
- Không ép sát khung module để tránh giãn nở nhiệt gây nứt kính, vi nứt cell hoặc biến dạng khung.
- Bố trí tránh bóng che trong khung giờ 9h–15h nếu có thể.
- Với mái bằng hoặc hệ nâng góc, phải kiểm tra bóng đổ giữa các hàng module.

## 3. String DC

- Phải kiểm tra đồng thời:
  - `Voc_cold <= Vmax inverter`
  - `Vmp_hot >= MPPT_min inverter`
- Dùng nhiệt độ cell worst-case Việt Nam: 70°C nếu không có dữ liệu tốt hơn.
- Không trộn module khác công suất, khác lô hoặc khác thông số trong cùng một string.

## 4. Cáp DC/AC

- Cáp DC dùng loại PV1-F hoặc tương đương đạt IEC 62930.
- Sụt áp DC mục tiêu: <= 1%.
- Sụt áp AC mục tiêu: <= 1%.
- Tổng sụt áp DC + AC không vượt 3%.
- Không trộn connector MC4 khác hãng nếu không được xác nhận tương thích.

## 5. Bảo vệ điện

- Phía DC cần có CB/fuse phù hợp dòng Isc và điện áp hệ thống.
- Phải có SPD DC và SPD AC cho hệ hòa lưới.
- Phải có chống phát ngược nếu thiết kế tự sản tự tiêu không bán điện.
- Trước khi đấu inverter phải đo Voc, Isc từng string và đo cách điện DC.

## 6. Nối đất, chống sét, PCCC

- Khung module, rail, inverter và tủ điện phải nối đất đúng thiết kế.
- Điện trở nối đất mục tiêu: <= 4 Ω.
- Không chặn lối đi, cửa mái, thang thoát hiểm hoặc vùng thao tác PCCC.
- Phải để hành lang thao tác/bảo trì đủ an toàn theo yêu cầu công trình.

## 7. Vị trí inverter

- Inverter đặt nơi thông thoáng, khô ráo, tránh nắng trực tiếp và tránh nước mưa tạt.
- Không đặt inverter trong không gian kín, nóng, thiếu đối lưu gió.
- Phải chừa khoảng hở quanh inverter theo manual hãng để tránh derating.

## 8. Hồ sơ & nghiệm thu

- Lưu datasheet module, inverter, cáp, CB/fuse, SPD, connector.
- Lưu layout as-built, sơ đồ string, sơ đồ single-line, biên bản đo tiếp địa và đo cách điện.
- Mọi thay đổi vật tư so với thiết kế phải được ghi nhận lại.
