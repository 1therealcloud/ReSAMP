.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _ZTV24CTaskSimpleCarDriveTimed:byte
extern _eh_handler_46f570:near
public _ZNK24CTaskSimpleCarDriveTimed5CloneEv
public loc_46f5e0
.text segment byte public use32 'CODE'
_ZNK24CTaskSimpleCarDriveTimed5CloneEv:
push -1
push offset _eh_handler_46f570
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 070h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_46f5e0
mov eax, dword ptr [edi + 8]
push ebp
mov ebp, dword ptr [edi + 060h]
push ebx
push ebx
push eax
mov ecx, esi
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov dword ptr [esi + 060h], ebp
mov dword ptr [esi], offset _ZTV24CTaskSimpleCarDriveTimed
pop ebp
pop edi
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 068h], ebx
mov byte ptr [esi + 06Ch], bl
mov byte ptr [esi + 06Dh], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_46f5e0:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
