.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN8CWeather4RainE:byte
extern _ZNK14CCollisionData16GetTrianglePointER7CVectori:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _rand:near
extern pSplashFx:byte
extern unk_858b18:byte
extern unk_858c7c:byte
extern unk_871fc8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN8CVehicle23AddWaterSplashParticlesEv
public loc_6ddf76
public loc_6ddf84
public loc_6ddf89
public loc_6ddfe0
public loc_6de108
public loc_6de22a
public loc_6de233
public loc_6de236
.text segment byte public use32 'CODE'
_ZN8CVehicle23AddWaterSplashParticlesEv:
sub esp, 0C4h
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6ddf76
lea ecx, [ebx + 4]
loc_6ddf76:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6ddf84
add eax, 030h
jmp short loc_6ddf89
loc_6ddf84:
mov eax, offset unk_b6f02c
loc_6ddf89:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp qword ptr ds:[unk_871fc8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_6de236
push ebp
push esi
push edi
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov esi, dword ptr [eax + 02Ch]
movsx ebp, word ptr [esi + 4]
xor edi, edi
test ebp, ebp
mov dword ptr [esp + 048h], ebp
jle near ptr loc_6de233
nop
loc_6ddfe0:
mov eax, dword ptr [esi + 018h]
movzx ecx, word ptr [eax + edi*8]
push ecx
lea edx, [esp + 08Ch]
push edx
mov ecx, esi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
mov ecx, dword ptr [ebx + 014h]
lea eax, [esp + 088h]
push eax
push ecx
lea edx, [esp + 028h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr [esi + 018h]
movzx ecx, word ptr [eax + edi*8 + 2]
add esp, 0Ch
push ecx
lea edx, [esp + 0B0h]
push edx
mov ecx, esi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
mov ecx, dword ptr [ebx + 014h]
lea eax, [esp + 0ACh]
push eax
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr [esi + 018h]
movzx ecx, word ptr [eax + edi*8 + 4]
add esp, 0Ch
push ecx
lea edx, [esp + 098h]
push edx
mov ecx, esi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
mov ecx, dword ptr [ebx + 014h]
lea eax, [esp + 094h]
push eax
push ecx
lea edx, [esp + 060h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
push 03CF5C28Fh
push 0
push 03CA3D70Ah
push 03EB33333h
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 0D4h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 034h]
fld dword ptr ds:[_ZN8CWeather4RainE]
fmul dword ptr ds:[unk_858b18]
call near ptr __ftol2
mov ecx, 1
sub ecx, eax
test ecx, ecx
jle near ptr loc_6de22a
mov ebp, ecx
loc_6de108:
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 010h]
call near ptr _rand
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
lea eax, [esp + 0C8h]
push eax
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
push 0
lea ecx, [esp + 07Ch]
fmul st(0), st(1)
fld dword ptr [esp + 048h]
push ecx
fmul st(0), st(2)
mov ecx, dword ptr ds:[pSplashFx]
lea edx, [esp + 098h]
push edx
fstp dword ptr [esp + 094h]
fld dword ptr [esp + 054h]
mov dword ptr [esp + 084h], 0
fmul st(0), st(2)
mov dword ptr [esp + 088h], 0
mov dword ptr [esp + 08Ch], 0
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 060h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 064h]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 0C8h]
fxch st(1)
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 06Ch]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 0C8h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 06Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 09Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 094h]
fstp dword ptr [esp + 0A0h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 098h]
fstp dword ptr [esp + 0A4h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec ebp
jne near ptr loc_6de108
mov ebp, dword ptr [esp + 048h]
loc_6de22a:
inc edi
cmp edi, ebp
jl near ptr loc_6ddfe0
loc_6de233:
pop edi
pop esi
pop ebp
loc_6de236:
pop ebx
add esp, 0C4h
ret
db 090h,090h
.text ends
end
