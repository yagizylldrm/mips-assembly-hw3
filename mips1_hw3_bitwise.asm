.data
input_prompt: .asciiz "Enter an integer (N >= 0): "
output_msg: .asciiz "Result is: "
error_msg: .asciiz "Error! You've entered a negative integer. Try again.\n"

.text
main:
    # prompt user to input
    li $v0, 4
    la $a0, input_prompt
    syscall

    # get input and move it to $s0
    li $v0, 5
    syscall
    move $s0, $v0

    # if n < 0, output error message and get input again
    bltz $s0, error

    # res = 0
    li $s1, 0

    # bit = maximum possible power of 2 (2^30)
    li $s2, 1
    sll $s2, $s2, 30

    # go to the first loop
    j bit_loop

error:
    # output error message
    li $v0, 4
    la $a0, error_msg
    syscall

    # go back to main to get input
    j main

bit_loop:
    # if bit <= n, exit the loop
    ble $s2, $s0, result_loop

    # else, bit = bit >> 2 (bit / 4) and continue the loop
    srl $s2, $s2, 2

    # go to the second loop
    j bit_loop
    
result_loop:
    #if bit == 0, exit the loop
    beqz $s2, exit_loop

    # res + bit
    add $t0, $s1, $s2

    # if n >= (res + bit), go to if block
    bge $s0, $t0, if_block

    # else, res = res >> 1
    srl $s1, $s1, 1

    # update bit at the end of loop
    j update_bit

if_block:

    # n = n - (res + bit)
    sub $s0, $s0, $t0

    # res = (res >> 1) + bit
    srl $s1, $s1, 1
    add $s1, $s1, $s2

    # go back to loop
    j update_bit

update_bit:
    # bit = bit >> 2 (bit / 4)
    srl $s2, $s2, 2

    # go back to loop
    j result_loop

exit_loop:
    # output message
    li $v0, 4
    la $a0, output_msg
    syscall

    # output result
    li $v0, 1
    move $a0, $s1
    syscall

    # exit the program
    li $v0, 10
    syscall
