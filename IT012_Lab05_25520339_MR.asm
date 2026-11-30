# Ho ten: Nguyen Van Anh Duc
# MSSV  : 25520339
.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  la   $a0, usage_arr
  li   $a1, 12
  jal  sum_rec
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# sum_rec: $a0 = dia chi phan tu dau, $a1 = so phan tu, tra ve $v0 = tong
#   thanh ghi su dung: $s0, $ra
sum_rec:
  bne  $a1, $zero, sr_rec
  add  $v0, $zero, $zero
  jr   $ra
sr_rec:
  addi $sp, $sp, -8
  sw   $ra, 4($sp)
  sw   $s0, 0($sp)
  lw   $s0, 0($a0)
  addi $a0, $a0, 4
  addi $a1, $a1, -1
  jal  sum_rec
  add  $v0, $s0, $v0
  lw   $s0, 0($sp)
  lw   $ra, 4($sp)
  addi $sp, $sp, 8
  jr   $ra
