.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _ZN10Interior_c10IsPtInsideEP5RwV3dfff
public loc_5914bd
.text segment byte public use32 'CODE'
_ZN10Interior_c10IsPtInsideEP5RwV3dfff:
sub esp, 0Ch
fld dword ptr [ecx + 048h]
mov eax, dword ptr [esp + 010h]
fsubr dword ptr [eax]
mov edx, dword ptr [ecx + 014h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 04Ch]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 8]
movzx eax, byte ptr [edx + 2]
mov dword ptr [esp + 010h], eax
fsub dword ptr [ecx + 050h]
fstp dword ptr [esp + 8]
fld dword ptr [ecx + 01Ch]
fmul dword ptr [esp + 4]
fld dword ptr [ecx + 018h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fabs
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 014h]
fcompp
fnstsw ax
test ah, 5
jnp short loc_5914bd
fld dword ptr [ecx + 02Ch]
movzx eax, byte ptr [edx + 3]
mov dword ptr [esp + 010h], eax
fmul dword ptr [esp + 4]
fld dword ptr [ecx + 028h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [ecx + 030h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fabs
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 018h]
fcompp
fnstsw ax
test ah, 5
jnp short loc_5914bd
fld dword ptr [ecx + 03Ch]
fmul dword ptr [esp + 4]
fld dword ptr [ecx + 038h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [ecx + 040h]
movzx ecx, byte ptr [edx + 4]
fmul dword ptr [esp + 8]
mov dword ptr [esp + 010h], ecx
faddp st(1), st(0)
fabs
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 01Ch]
fcompp
fnstsw ax
test ah, 5
jnp short loc_5914bd
mov al, 1
add esp, 0Ch
ret 010h
loc_5914bd:
xor al, al
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
