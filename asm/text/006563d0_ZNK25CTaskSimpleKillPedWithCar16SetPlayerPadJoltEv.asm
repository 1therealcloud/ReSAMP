.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern __ftol2:near
extern fOne:byte
extern unk_858a14:byte
extern unk_859f80:byte
extern unk_86c688:byte
public _ZNK25CTaskSimpleKillPedWithCar16SetPlayerPadJoltEv
public loc_65643f
public loc_656470
public loc_65649d
.text segment byte public use32 'CODE'
_ZNK25CTaskSimpleKillPedWithCar16SetPlayerPadJoltEv:
push ecx
push esi
mov esi, dword ptr [ecx + 8]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne near ptr loc_65649d
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 08Ch]
fstp dword ptr [esp + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr [esp + 4]
fmul dword ptr ds:[unk_86c688]
fadd dword ptr ds:[unk_858a14]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 041h
jne short loc_65643f
fld dword ptr ds:[unk_859f80]
jmp short loc_656470
loc_65643f:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr [esp + 4]
fmul dword ptr ds:[unk_86c688]
fadd dword ptr ds:[unk_858a14]
loc_656470:
call near ptr __ftol2
mov byte ptr [esp + 4], al
mov ecx, dword ptr [esp + 4]
push 0
push ecx
movzx ecx, al
mov eax, 09C40h
cdq
idiv ecx
push eax
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
loc_65649d:
pop esi
pop ecx
ret
.text ends
end
