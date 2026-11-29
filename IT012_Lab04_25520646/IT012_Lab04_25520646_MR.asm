# Ho va ten: Nguyễn Thanh Hưng
# MSSV: 25520646
# Muc dich: Dem so thang theo tung bac gia dien

.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0
mb:      .asciiz "Bac "

# Ma nguon 8 - dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang

  add  $s4, $zero, $zero # Tong dien nang
  li   $s5, 0x80000000  # Max ban dau = so nguyen co dau nho nhat
  add  $s6, $zero, $zero # Thang dat max dau tien

Loop:
  beq  $s2, $s3, Done
  sll  $t1, $s2, 2      # $t1 = do doi cua phan tu
  add  $t2, $s0, $t1    # $t2 = dia chi reading[i]
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3    # $t5 = dien nang thang hien tai
  add  $t6, $s1, $t1    # $t6 = dia chi usage[i]
  sw   $t5, 0($t6)
  addi $t7, $s2, 1      # $t7 = so thang (bat dau tu 1)

  add  $s4, $s4, $t5
  slt  $t6, $s5, $t5
  beq  $t6, $zero, InThang
  add  $s5, $t5, $zero
  add  $s6, $t7, $zero
InThang:
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t7, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $t5, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  addi $s2, $s2, 1
  j    Loop
Done:
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 4
  la   $a0, mm
  syscall
  li   $v0, 1
  add  $a0, $s6, $zero
  syscall
  li   $v0, 4
  la   $a0, lp
  syscall
  li   $v0, 1
  add  $a0, $s5, $zero
  syscall
  li   $v0, 4
  la   $a0, rp
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  # $s2: chi so, $s3: so thang, $s7: dia chi nen cnt.
  # $t5: dien nang, $t7: bac, $t1-$t3: do doi, dia chi, bien dem.
  la   $s7, cnt
  add  $s2, $zero, $zero
DemThang:
  beq  $s2, $s3, ChuanBiIn
  sll  $t1, $s2, 2
  add  $t2, $s1, $t1
  lw   $t5, 0($t2)
  slti $t0, $t5, 101
  bne  $t0, $zero, Bac1
  slti $t0, $t5, 151
  bne  $t0, $zero, Bac2
  slti $t0, $t5, 201
  bne  $t0, $zero, Bac3
Bac4:
  addi $t7, $zero, 4
  j    TangDem
Bac1:
  addi $t7, $zero, 1
  j    TangDem
Bac2:
  addi $t7, $zero, 2
  j    TangDem
Bac3:
  addi $t7, $zero, 3
  j    TangDem
TangDem:
  addi $t1, $t7, -1
  sll  $t1, $t1, 2
  add  $t2, $s7, $t1
  lw   $t3, 0($t2)
  addi $t3, $t3, 1
  sw   $t3, 0($t2)
  addi $s2, $s2, 1
  j    DemThang
ChuanBiIn:
  add  $s2, $zero, $zero
  addi $s3, $zero, 4
InSoThang:
  beq  $s2, $s3, KetThuc
  sll  $t1, $s2, 2
  add  $t2, $s7, $t1
  lw   $t3, 0($t2)
  addi $t7, $s2, 1
  li   $v0, 4
  la   $a0, mb
  syscall
  li   $v0, 1
  add  $a0, $t7, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $t3, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  addi $s2, $s2, 1
  j    InSoThang
KetThuc:
  li   $v0, 10
  syscall
