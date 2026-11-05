.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveC2EP8CVehiclefii:near
extern _ZN5CTasknwEj:near
extern _ZTV26CTaskComplexCarDriveWander:byte
extern _eh_handler_63dd00:near
public _ZNK26CTaskComplexCarDriveWander5CloneEv
public loc_63dd54
.text segment byte public use32 'CODE'
_ZNK26CTaskComplexCarDriveWander5CloneEv:
push -1
push offset _eh_handler_63dd00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 024h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_63dd54
mov eax, dword ptr [edi + 018h]
fld dword ptr [edi + 010h]
push eax
push -1
push ecx
mov ecx, dword ptr [edi + 0Ch]
fstp dword ptr [esp]
push ecx
mov ecx, esi
call near ptr _ZN20CTaskComplexCarDriveC2EP8CVehiclefii
mov dword ptr [esi], offset _ZTV26CTaskComplexCarDriveWander
mov eax, esi
loc_63dd54:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
