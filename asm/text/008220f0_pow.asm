.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __pow_pentium4:near
extern sub_822184:near
extern unk_c9c400:byte
public _pow
public loc_822124
.text segment byte public use32 'CODE'
_pow:
cmp dword ptr ds:[unk_c9c400], 0
je near ptr sub_822184
sub esp, 8
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 01F80h
cmp eax, 01F80h
jne short loc_822124
fnstcw word ptr [esp]
mov ax, word ptr [esp]
and ax, 07Fh
cmp ax, 07Fh
loc_822124:
lea esp, [esp + 8]
db 075h,05Ah ; jne 0x822184
jmp near ptr __pow_pentium4
db 090h
.text ends
end
