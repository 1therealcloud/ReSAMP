.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CWeapon35EvaluateTargetForHeatSeekingMissileEP7CEntityR7CVectorS3_fbS1_:near
extern fZero:byte
extern unk_858c80:byte
public _ZN7CWeapon31PickTargetForHeatSeekingMissileE7CVectorS0_fP7CEntitybS2_
public loc_73f982
public loc_73fa01
public loc_73fa03
public loc_73fa11
.text segment byte public use32 'CODE'
_ZN7CWeapon31PickTargetForHeatSeekingMissileE7CVectorS0_fP7CEntitybS2_:
sub esp, 014h
fld dword ptr [esp + 024h]
push ebp
fmul dword ptr ds:[unk_858c80]
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
fld dword ptr [esp + 02Ch]
push edi
fmul dword ptr ds:[unk_858c80]
xor eax, eax
fld dword ptr [esp + 034h]
mov dword ptr [esp + 0Ch], eax
fmul dword ptr ds:[unk_858c80]
mov dword ptr [esp + 8], 047C34FF3h
fstp dword ptr [esp + 018h]
fxch st(1)
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 028h]
mov edi, dword ptr [ebp + 8]
test edi, edi
je near ptr loc_73fa11
push ebx
mov ebx, edi
push esi
imul ebx, ebx, 0A18h
loc_73f982:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebx, 0A18h
test cl, cl
js short loc_73fa03
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_73fa03
cmp esi, dword ptr [esp + 044h]
je short loc_73fa03
test byte ptr [esi + 042Dh], 040h
je short loc_73fa03
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_73fa03
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 040h]
push ecx
push edx
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 038h]
push edx
push esi
call near ptr _ZN7CWeapon35EvaluateTargetForHeatSeekingMissileEP7CEntityR7CVectorS3_fbS1_
fcom dword ptr ds:[fZero]
add esp, 018h
fnstsw ax
test ah, 1
jne short loc_73fa01
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_73fa01
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], esi
jmp short loc_73fa03
loc_73fa01:
fstp st(0)
loc_73fa03:
test edi, edi
jne near ptr loc_73f982
mov eax, dword ptr [esp + 014h]
pop esi
pop ebx
loc_73fa11:
pop edi
pop ebp
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
