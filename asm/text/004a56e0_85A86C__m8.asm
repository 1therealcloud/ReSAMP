.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z11RwV3dLengthPK5RwV3d:near
extern _ZN16FxInterpInfo32_c6GetValEPff:near
extern fZero:byte
extern unk_858b1c:byte
public _85A86C__m8
public loc_4a56f4
public loc_4a5700
public loc_4a5769
public loc_4a57b6
.text segment byte public use32 'CODE'
_85A86C__m8:
mov al, byte ptr [ecx + 6]
sub esp, 04Ch
test al, al
je short loc_4a56f4
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 054h], eax
jmp short loc_4a5700
loc_4a56f4:
fld dword ptr [esp + 050h]
fdiv dword ptr [esp + 05Ch]
fstp dword ptr [esp + 054h]
loc_4a5700:
mov edx, dword ptr [esp + 054h]
push esi
push edx
lea eax, [esp + 014h]
push eax
add ecx, 8
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
fld dword ptr [esp + 010h]
mov esi, dword ptr [esp + 068h]
fsub dword ptr [esi]
lea ecx, [esp + 4]
push ecx
fstp dword ptr [esp + 8]
fld dword ptr [esi + 4]
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 8]
fsubr dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
call near ptr _Z11RwV3dLengthPK5RwV3d
fst dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_4a5769
lea edx, [esp + 4]
push edx
lea eax, [esp + 8]
push eax
call near ptr _RwV3dNormalize
fstp st(0)
add esp, 8
loc_4a5769:
fld dword ptr [esp + 058h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_4a57b6
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 05Ch]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fxch st(1)
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fadd dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 8]
fadd dword ptr [esi + 010h]
fstp dword ptr [esi + 010h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
loc_4a57b6:
pop esi
add esp, 04Ch
ret 018h
db 090h,090h,090h
.text ends
end
