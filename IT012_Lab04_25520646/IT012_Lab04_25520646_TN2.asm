# Ho va ten: Nguyễn Thanh Hưng
# MSSV: 25520646
# Muc dich: Doc dien nang va in bac gia

# Ma nguon 5 - phan bac dien nang
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
 
.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall
  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)
  # $s0: kWh, $s1: bac, $t0: ket qua so sanh.
  slti $t0, $s0, 101
  bne  $t0, $zero, Bac1
  slti $t0, $s0, 151
  bne  $t0, $zero, Bac2
  slti $t0, $s0, 201
  bne  $t0, $zero, Bac3
Bac4:
  addi $s1, $zero, 4
  j    InBac
Bac1:
  addi $s1, $zero, 1
  j    InBac
Bac2:
  addi $s1, $zero, 2
  j    InBac
Bac3:
  addi $s1, $zero, 3
  j    InBac
InBac:
  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s1, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall
