.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859a3c:byte
extern unk_885000:byte
extern unk_885004:byte
extern unk_8e26e0:byte
public sub_80ad90
.text segment byte public use32 'CODE'
sub_80ad90:
sub esp, 018h
mov eax, dword ptr ds:[unk_8e26e0]
mov ecx, 8
sub ecx, eax
mov al, 1
shl al, cl
mov ecx, dword ptr [esp + 020h]
mov dl, byte ptr [ecx]
dec al
and dl, al
db 088h,054h,024h,00h ; mov byte ptr [esp], dl
mov dl, byte ptr [ecx + 1]
and dl, al
mov byte ptr [esp + 1], dl
mov dl, byte ptr [ecx + 2]
mov cl, byte ptr [ecx + 3]
and dl, al
and cl, al
mov byte ptr [esp + 2], dl
mov byte ptr [esp + 3], cl
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov eax, dword ptr [esp + 1]
and edx, 0FFh
mov ecx, dword ptr [esp + 2]
mov dword ptr [esp + 020h], edx
and eax, 0FFh
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
mov edx, dword ptr [esp + 3]
and ecx, 0FFh
and edx, 0FFh
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 014h]
fxch st(2)
fmul dword ptr ds:[unk_885004]
fxch st(2)
fmul dword ptr ds:[unk_885000]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fmul dword ptr [esp + 024h]
fadd dword ptr [eax + 014h]
fstp dword ptr [eax + 014h]
fxch st(1)
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 8]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fadd dword ptr [esp + 8]
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fadd st(0), st(2)
fstp dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fadd st(0), st(1)
fstp dword ptr [eax + 0Ch]
fstp st(0)
fstp st(0)
fld dword ptr [eax + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [eax + 010h]
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
