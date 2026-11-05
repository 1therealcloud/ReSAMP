.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIpow_pentium4:near
extern sub_82218d:near
extern unk_c9c400:byte
public __CIpow
public loc_822160
public loc_82216b
.text segment byte public use32 'CODE'
__CIpow:
cmp dword ptr ds:[unk_c9c400], 0
je short loc_82216b
sub esp, 8
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 01F80h
cmp eax, 01F80h
jne short loc_822160
fnstcw word ptr [esp]
mov ax, word ptr [esp]
and ax, 07Fh
cmp ax, 07Fh
loc_822160:
lea esp, [esp + 8]
jne short loc_82216b
jmp near ptr __CIpow_pentium4
loc_82216b:
sub esp, 014h
fxch st(1)
fstp qword ptr [esp]
fst qword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
call near ptr sub_82218d
add esp, 014h
ret
.text ends
end
