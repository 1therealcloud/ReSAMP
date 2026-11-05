.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z11RwV3dLengthPK5RwV3d:near
extern _ZN16FxInterpInfo32_c6GetValEPff:near
extern fZero:byte
extern sub_4a4880:near
extern unk_858b1c:byte
public _85A878__m8
public loc_4a5864
public loc_4a5873
public loc_4a5924
public loc_4a5974
.text segment byte public use32 'CODE'
_85A878__m8:
mov al, byte ptr [ecx + 6]
sub esp, 074h
test al, al
je short loc_4a5864
mov eax, dword ptr [esp + 07Ch]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jmp short loc_4a5873
loc_4a5864:
fld dword ptr [esp + 078h]
fdiv dword ptr [esp + 084h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
loc_4a5873:
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
push esi
push edx
lea eax, [esp + 03Ch]
push eax
add ecx, 8
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 040h]
mov esi, dword ptr [esp + 090h]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 014h], ecx
push esi
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], edx
push ecx
lea edx, [esp + 028h]
mov dword ptr [esp + 024h], eax
push edx
lea eax, [esp + 038h]
push eax
call near ptr sub_4a4880
fld dword ptr [esp + 03Ch]
fsub dword ptr [esi]
lea ecx, [esp + 018h]
push ecx
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsubr dword ptr [esp + 044h]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
fsubr dword ptr [esp + 048h]
fstp dword ptr [esp + 024h]
call near ptr _Z11RwV3dLengthPK5RwV3d
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
add esp, 014h
fnstsw ax
test ah, 041h
jne short loc_4a5924
lea edx, [esp + 8]
push edx
lea eax, [esp + 0Ch]
push eax
call near ptr _RwV3dNormalize
fstp st(0)
add esp, 8
loc_4a5924:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_4a5974
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 084h]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fadd dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 010h]
fstp dword ptr [esi + 010h]
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
loc_4a5974:
pop esi
add esp, 074h
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
