.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed19PositionAttachedPedEv:near
extern _ZN7CCamera22SetNewPlayerWeaponModeEsss:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN4CPed17AttachPedToEntityEP7CEntity7CVectortf11eWeaponType
public loc_5e7cc7
public loc_5e7cce
public loc_5e7d1d
public loc_5e7d23
public loc_5e7d34
public loc_5e7d62
public loc_5e7d6f
public loc_5e7d87
public loc_5e7da5
public loc_5e7df5
public loc_5e7dfb
public loc_5e7e1e
.text segment byte public use32 'CODE'
_ZN4CPed17AttachPedToEntityEP7CEntity7CVectortf11eWeaponType:
push ebp
mov ebp, dword ptr [esp + 8]
test ebp, ebp
push esi
mov esi, ecx
je short loc_5e7cc7
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_5e7cce
loc_5e7cc7:
pop esi
xor eax, eax
pop ebp
ret 01Ch
loc_5e7cce:
lea eax, [esi + 0FCh]
push eax
mov ecx, ebp
mov dword ptr [eax], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
lea eax, [esi + 076Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
mov dx, word ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 020h]
mov dword ptr [esi + 077Ch], eax
mov eax, dword ptr [esi + 0598h]
test eax, eax
mov word ptr [esi + 0778h], dx
je short loc_5e7d1d
cmp eax, 1
jne short loc_5e7d23
loc_5e7d1d:
and dword ptr [esi + 01Ch], 0FFFFFFFEh
jmp short loc_5e7d34
loc_5e7d23:
mov cl, byte ptr [ebp + 036h]
and cl, 7
cmp cl, 2
jne short loc_5e7d34
mov dword ptr [esi + 0128h], ebp
loc_5e7d34:
cmp dword ptr [esi + 070Ch], 037h
jne short loc_5e7d62
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + esi*1]
mov edx, dword ptr [ecx + 05A0h]
mov dword ptr [esi + 070Ch], edx
mov ecx, dword ptr [ecx + 05ACh]
mov dword ptr [esi + 0784h], ecx
loc_5e7d62:
test eax, eax
je short loc_5e7d6f
cmp eax, 1
jne near ptr loc_5e7e1e
loc_5e7d6f:
push ebx
mov ebx, dword ptr [esp + 028h]
test ebx, ebx
je short loc_5e7d87
push 1
push 07530h
push ebx
mov ecx, esi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_5e7d87:
mov edx, dword ptr [esi + 0480h]
push ebx
mov ecx, esi
mov byte ptr [edx + 020h], bl
call near ptr _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType
cmp ebx, 02Bh
jne short loc_5e7da5
push 0
push 0
push 02Eh
jmp short loc_5e7dfb
loc_5e7da5:
cmp word ptr [ebp + 022h], 0152h
jne short loc_5e7df5
push 1
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 018h]
shr eax, 2
add esp, 8
test al, 1
jne short loc_5e7df5
push 0
push 0
push 041h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
mov eax, dword ptr [esi + 0480h]
or dword ptr [eax + 034h], 8
pop ebx
mov ecx, esi
mov dword ptr [esi + 0530h], 0Ch
call near ptr _ZN4CPed19PositionAttachedPedEv
pop esi
mov eax, ebp
pop ebp
ret 01Ch
loc_5e7df5:
push 0
push 0
push 02Dh
loc_5e7dfb:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
pop ebx
mov ecx, esi
mov dword ptr [esi + 0530h], 0Ch
call near ptr _ZN4CPed19PositionAttachedPedEv
pop esi
mov eax, ebp
pop ebp
ret 01Ch
loc_5e7e1e:
push edi
mov edi, dword ptr [esp + 028h]
push 1
push 07530h
push edi
mov ecx, esi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
pop edi
mov ecx, esi
call near ptr _ZN4CPed19PositionAttachedPedEv
pop esi
mov eax, ebp
pop ebp
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
