.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63dc20:near
public _ZNK19CTaskSimpleCarDrive5CloneEv
public loc_63dc64
public loc_63dc66
.text segment byte public use32 'CODE'
_ZNK19CTaskSimpleCarDrive5CloneEv:
push -1
push offset _eh_handler_63dc20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 060h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63dc64
mov ecx, dword ptr [esi + 8]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_63dc66
loc_63dc64:
xor eax, eax
loc_63dc66:
mov cl, byte ptr [eax + 05Ch]
mov dl, byte ptr [esi + 05Ch]
xor dl, cl
and dl, 4
xor cl, dl
mov byte ptr [eax + 05Ch], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
