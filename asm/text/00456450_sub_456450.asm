.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
extern unk_9788d2:byte
extern unk_97d652:byte
public sub_456450
public loc_456460
public loc_4564e5
.text segment byte public use32 'CODE'
sub_456450:
sub esp, 01Ch
mov ecx, offset unk_9788d2
jmp short loc_456460
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_456460:
movsx eax, word ptr [ecx - 2]
movsx edx, word ptr [ecx]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 2]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858c48]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr ds:[unk_858c48]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fxch st(1)
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 4]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 028h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jnp short loc_4564e5
add ecx, 020h
cmp ecx, offset unk_97d652
jl short loc_456460
xor al, al
add esp, 01Ch
ret
loc_4564e5:
mov al, 1
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
