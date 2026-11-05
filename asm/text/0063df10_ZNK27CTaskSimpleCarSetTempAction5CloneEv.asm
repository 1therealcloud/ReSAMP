.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _ZTV27CTaskSimpleCarSetTempAction:byte
extern _eh_handler_63df10:near
public _ZNK27CTaskSimpleCarSetTempAction5CloneEv
public loc_63df69
.text segment byte public use32 'CODE'
_ZNK27CTaskSimpleCarSetTempAction5CloneEv:
push -1
push offset _eh_handler_63df10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 068h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_63df69
push ebx
mov ebx, dword ptr [edi + 064h]
push ebp
mov ebp, dword ptr [edi + 060h]
push eax
push eax
mov eax, dword ptr [edi + 8]
push eax
mov ecx, esi
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov dword ptr [esi + 060h], ebp
pop ebp
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi], offset _ZTV27CTaskSimpleCarSetTempAction
mov eax, esi
pop ebx
loc_63df69:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
