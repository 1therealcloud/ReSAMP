.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?terminate@@YAXXZ:near
extern __try:near
extern unk_888360:byte
extern unk_8e310c:byte
public sub_827adf
public loc_827b03
public loc_827b07
.text segment byte public use32 'CODE'
sub_827adf:
push 8
push offset unk_888360
call near ptr __try
mov eax, dword ptr ds:[unk_8e310c]
test eax, eax
je short loc_827b07
and dword ptr [ebp - 4], 0
call eax
jmp short loc_827b03
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
loc_827b03:
or dword ptr [ebp - 4], 0FFFFFFFFh
loc_827b07:
jmp near ptr ?terminate@@YAXXZ
.text ends
end
