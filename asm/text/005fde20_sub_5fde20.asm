.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern aimoffsets:byte
extern sub_5fdc00:near
extern unk_c8a8ac:byte
extern unk_c8a8b0:byte
extern unk_c8a8b4:byte
public sub_5fde20
public loc_5fde57
public loc_5fde5a
public loc_5fde91
public loc_5fde97
public loc_5fded1
public loc_5fded7
.text segment byte public use32 'CODE'
sub_5fde20:
sub esp, 01Ch
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi]
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
mov esi, dword ptr [eax + ecx*1 + 05A0h]
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx + 014h]
add esp, 8
test edx, edx
je short loc_5fde57
add edx, 030h
jmp short loc_5fde5a
loc_5fde57:
lea edx, [ecx + 4]
loc_5fde5a:
mov esi, dword ptr [edx]
movsx eax, word ptr [eax + 06Ch]
mov dword ptr [esp + 0Ch], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 046Ch]
lea eax, [eax + eax*2]
shr ecx, 01Ah
shl eax, 3
and cl, 1
mov dword ptr [esp + 010h], esi
je short loc_5fde91
fld dword ptr [eax + unk_c8a8b0]
jmp short loc_5fde97
loc_5fde91:
fld dword ptr [eax + aimoffsets]
loc_5fde97:
test cl, cl
fld st(0)
fmul dword ptr [edx]
fld st(1)
fmul dword ptr [edx + 4]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [edx + 8]
fstp dword ptr [esp + 020h]
fadd dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
je short loc_5fded1
fld dword ptr [eax + unk_c8a8b4]
jmp short loc_5fded7
loc_5fded1:
fld dword ptr [eax + unk_c8a8ac]
loc_5fded7:
fld st(0)
mov esi, dword ptr [esp + 028h]
fmul dword ptr [edx + 020h]
fld st(1)
fmul dword ptr [edx + 024h]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [edx + 028h]
mov edx, dword ptr [esi + 4]
fstp dword ptr [esp + 020h]
fadd st(0), st(2)
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esi]
fstp st(0)
fstp st(0)
push ecx
fld dword ptr [esp + 028h]
push edx
fadd dword ptr [esp + 020h]
push eax
fstp dword ptr [esp + 024h]
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esi + 8]
fsub dword ptr [esi]
add esp, 010h
fld dword ptr [esp + 010h]
push 0
fsub dword ptr [esi + 4]
push ecx
push ecx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp]
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 018h]
add esp, 010h
push eax
push 0
push ecx
push edx
mov ecx, edi
call near ptr sub_5fdc00
pop edi
pop esi
add esp, 01Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
