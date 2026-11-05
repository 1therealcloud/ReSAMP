.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __errcode
public loc_82e58e
public loc_82e596
public loc_82e59e
public loc_82e5a4
public loc_82e5a6
.text segment byte public use32 'CODE'
__errcode:
mov al, byte ptr [esp + 4]
test al, 020h
je short loc_82e58e
push 5
jmp short loc_82e5a4
loc_82e58e:
test al, 8
je short loc_82e596
xor eax, eax
inc eax
ret
loc_82e596:
test al, 4
je short loc_82e59e
push 2
jmp short loc_82e5a4
loc_82e59e:
test al, 1
je short loc_82e5a6
push 3
loc_82e5a4:
pop eax
ret
loc_82e5a6:
movzx eax, al
and eax, 2
shl eax, 1
ret
.text ends
end
