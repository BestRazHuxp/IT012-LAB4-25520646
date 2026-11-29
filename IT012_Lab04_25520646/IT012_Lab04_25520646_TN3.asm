# Ho va ten: Nguyễn Thanh Hưng
# MSSV: 25520646
# Muc dich: Tinh dien nang tung thang, tong nam va thang cao nhat

.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1120, 1381, 1617, 1808, 1964, 2090, 2196
         .word 2297, 2413, 2559, 2730, 2941, 3187
usage:   .space 48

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
  li   $v0, 10
  syscall
