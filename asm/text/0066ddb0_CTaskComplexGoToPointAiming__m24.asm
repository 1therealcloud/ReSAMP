.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_66ddb0:near
extern sub_6688d0:near
public CTaskComplexGoToPointAiming__m24
public loc_66de5a
public loc_66de5c
public loc_66de77
public loc_66de8f
public loc_66deb4
public loc_66decf
public loc_66dee7
public loc_66def7
public loc_66df17
public loc_66df2d
public loc_66df60
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAiming__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_66ddb0
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov dl, byte ptr [esi + 034h]
push edi
mov edi, dword ptr [esp + 01Ch]
and dl, 0FEh
mov byte ptr [esi + 034h], dl
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
lea eax, [eax + edi*1 + 05A0h]
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 018h]
shr ecx, 1
mov ebx, 1
add esp, 8
db 084h,0CBh ; test bl, cl
je near ptr loc_66dee7
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne near ptr loc_66deb4
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0385h
push 03Ch
jne short loc_66de77
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_66de5a
push 0
push 3
push 3
jmp short loc_66de8f
loc_66de5a:
xor eax, eax
loc_66de5c:
mov edi, dword ptr [edi + 047Ch]
push 0
push eax
lea ecx, [edi + 4]
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
jmp short loc_66decf
loc_66de77:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], ebx
je short loc_66de5a
push 0
push ebx
push ebx
loc_66de8f:
sub esp, 0Ch
lea ecx, [esi + 014h]
mov ebx, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash
jmp short loc_66de5c
loc_66deb4:
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push 0
push ebx
push edi
mov ecx, eax
call dword ptr [edx + 018h]
loc_66decf:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], 2
jmp short loc_66df2d
loc_66dee7:
test byte ptr [eax + 018h], bl
je short loc_66df17
mov eax, dword ptr [eax]
cmp eax, ebx
je short loc_66def7
cmp eax, 3
jne short loc_66df17
loc_66def7:
push 03FCh
mov ecx, esi
call near ptr sub_6688d0
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_66df17:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], 5
loc_66df2d:
test eax, eax
je short loc_66df60
mov ecx, dword ptr [esi + 030h]
mov edx, dword ptr [esi + 02Ch]
push 0
push 0
push ecx
push edx
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esi + 020h]
push ecx
mov ecx, eax
push edx
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_66df60:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
