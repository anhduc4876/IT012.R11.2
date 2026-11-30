# Ho ten: Nguyen Van Anh Duc
# MSSV  : 25520339
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  add  $a0, $v0, $zero
  jal  tier
  add  $t1, $v0, $zero
  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $t1, $zero
  syscall
  li   $v0, 10
  syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
#   thanh ghi su dung: $t0
tier:
  slti $t0, $a0, 101
  beq  $t0, $zero, tier2
  addi $v0, $zero, 1
  jr   $ra
tier2:
  slti $t0, $a0, 151
  beq  $t0, $zero, tier3
  addi $v0, $zero, 2
  jr   $ra
tier3:
  slti $t0, $a0, 201
  beq  $t0, $zero, tier4
  addi $v0, $zero, 3
  jr   $ra
tier4:
  addi $v0, $zero, 4
  jr   $ra
