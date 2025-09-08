# Optimization for strcmp() function.
# Currently, RISCV only.

#ifdef __riscv_zbb
  .text
  .globl strcmp
  .type  strcmp, @function
strcmp:
  or a4, a0, a1
  li t2, -1
  andi a4, a4, 7
  bnez a4, .Lsimpleloop
  # Main loop for aligned strings
.Lloop:
  ld a2, 0(a0)
  ld a3, 0(a1)
  orc.b t0, a2
  bne t0, t2, .Lfoundnull
  addi a0, a0, 8
  addi a1, a1, 8
  beq a2, a3, .Lloop
  # Words don't match, and no null byte in first word.
  # Get bytes in big-endian order and compare.
  rev8 a2, a2
  rev8 a3, a3
  # Synthesize (a2 >= a3) ? 1 : -1 in a branchless sequence.
  sltu a0, a2, a3
  neg a0, a0
  ori a0, a0, 1
  ret
.Lfoundnull:
  # Found a null byte.
  # If words don't match, fall back to simple loop.
  bne a2, a3, .Lsimpleloop
  # Otherwise, strings are equal.
  li a0, 0
  ret
  # Simple loop for misaligned strings
.Lsimpleloop:
  lbu   a2, 0(a0)
  lbu   a3, 0(a1)
  addi  a0, a0, 1
  addi  a1, a1, 1
  bne   a2, a3, 1f
  bnez  a2, .Lsimpleloop
1:
  sub   a0, a2, a3
  ret
#endif
