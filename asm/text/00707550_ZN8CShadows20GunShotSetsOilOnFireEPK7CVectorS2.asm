.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah:near
extern _ZN8CShadows17aPermanentShadowsE:byte
extern gFireManager:byte
extern unk_87271c:byte
extern unk_c4ac62:byte
extern unk_c4b6e2:byte
public _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_
public loc_7075b4
public loc_7075be
public loc_70760d
public loc_70760f
public loc_707662
.text segment byte public use32 'CODE'
_ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_:
sub esp, 028h
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], eax
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_87271c]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 018h], ecx
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_87271c]
push ebx
push esi
push edi
or ebx, 0FFFFFFFFh
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 0Ch], 03F800000h
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
xor edi, edi
mov esi, offset unk_c4ac62
loc_7075b4:
mov al, byte ptr [esi]
cmp al, 4
je short loc_7075be
cmp al, 8
jne short loc_70760f
loc_7075be:
lea edx, [esi - 032h]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_87271c]
mov dword ptr [esp + 010h], eax
lea eax, [esp + 010h]
mov dword ptr [esp + 014h], ecx
push eax
fstp dword ptr [esp + 01Ch]
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
fcom dword ptr [esp + 018h]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_70760d
fstp dword ptr [esp + 0Ch]
mov ebx, edi
jmp short loc_70760f
loc_70760d:
fstp st(0)
loc_70760f:
add esi, 038h
inc edi
cmp esi, offset unk_c4b6e2
jl short loc_7075b4
test ebx, ebx
jl short loc_707662
push 1
push 0
mov eax, ebx
imul eax, eax, 038h
push 07D0h
push 0
push 0
mov byte ptr [eax + unk_c4ac62], 5
push 03FE66666h
lea eax, [eax + _ZN8CShadows17aPermanentShadowsE]
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah
loc_707662:
pop edi
pop esi
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
