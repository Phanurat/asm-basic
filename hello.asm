section .data
    ; ประกาศตัวแปรข้อความ (db = define bytes)
    ; เลข 10 คือรหัส ASCII ของการขึ้นบรรทัดใหม่ (\n)
    msg db "Hello from Assembly Linux!", 10
    msg_len equ $ - msg          ; คำนวณความยาวของข้อความให้โดยอัตโนมัติ

section .text
    global _start

_start:
    ; --- 1. สั่งพิมพ์ข้อความออกจอ (sys_write) ---
    mov rax, 1                  ; System Call ID ของ sys_write ใน Linux 64-bit คือ 1
    mov rdi, 1                  ; File Descriptor: 1 คือ Standard Output (หน้าจอ)
    mov rsi, msg                ; ส่ง Address (ที่อยู่) ของข้อความไปใน Register RSI
    mov rdx, msg_len            ; ส่งความยาวของข้อความไปใน Register RDX
    syscall                     ; เรียกให้ Kernel ของ Linux ทำงานตามที่เราสั่งด้านบน

    ; --- 2. สั่งจบโปรแกรมแบบปลอดภัย (sys_exit) ---
    mov rax, 60                 ; System Call ID ของ sys_exit คือ 60
    mov rdi, 0                  ; Return status: 0 หมายถึงโปรแกรมทำงานสำเร็จไม่มี Error
    syscall                     ; เรียกให้ Kernel สั่งปิดโปรแกรม