# ALU 8-bit

Đồ án ALU 8-bit viết bằng Verilog. Repo giữ mã nguồn, project Quartus, testbench, tài liệu và các báo cáo đã có; các thư mục build được loại khỏi Git.

## Chức năng

| `ALU_Sel` | Phép toán |
| --- | --- |
| `0000` | ADD |
| `0001` | ADC |
| `0010` | SUB |
| `0011` | SBC |
| `0100`–`1010` | AND, OR, XOR, NOT, NAND, NOR, XNOR |
| `1011`–`1110` | SHL, SHR, ROL, ROR |
| `1111` | CMP (`A - B`) |

Ngõ ra gồm `Result` và các cờ `Carry`, `Zero`, `Negative`, `Overflow`.

## Mã nguồn và chạy mô phỏng

- `Alu_8bit.v`: module top-level.
- `arithmetic_unit.v`, `logic_unit.v`, `shift_rotate_unit.v`, `compare_unit.v`, `flag_generator.v`: các khối chức năng.
- `tb_alu_8bit.v`: testbench có 22 ca kiểm tra.
- `Alu_8bit.qpf`, `Alu_8bit.qsf`, `Alu_8bit.sdc`: project Quartus Prime Lite 18.1, cấu hình Cyclone V `5CSXFC6D6F31C6`.

Mở `Alu_8bit.qpf` bằng Quartus, sau đó chạy **Tools > Run Simulation Tool > RTL Simulation** (cần ModelSim tương thích).

Hoặc dùng Icarus Verilog:

```sh
mkdir -p build
iverilog -g2012 -s tb_alu_8bit -o build/alu_tb.vvp \
  Alu_8bit.v arithmetic_unit.v logic_unit.v shift_rotate_unit.v \
  compare_unit.v flag_generator.v tb_alu_8bit.v
vvp build/alu_tb.vvp
```

Testbench in kết quả từng ca và tổng số PASS/FAIL; kiểm tra phần cuối log mô phỏng.

## Tài liệu và báo cáo

- `docs/`: tài liệu ALU, slide, tài liệu carry look-ahead/ripple-carry và quy trình post-layout.
- `docs/reports/`: PDF carry look-ahead, ripple-carry, bản in KLayout post-layout và các summary Quartus đã lưu.
- `docs/post-layout/`: metrics CSV/JSON và ảnh chụp kết quả post-layout.

Các báo cáo là kết quả đã lưu từ lần chạy trước, không tự được tạo lại khi mô phỏng RTL.

## Nội dung không đưa vào repo

Không lưu `db/`, `incremental_db/`, `output_files/`, `simulation/`, `work/`, file backup và kết quả build tạm. Gói post-layout đầy đủ cùng thư viện cell `sky130_fd_sc_hd.v` không được đưa vào vì chứa thư viện bên thứ ba; chỉ giữ báo cáo và metrics liên quan.
