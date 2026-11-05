.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveC2EP8CVehiclefii:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63dc90:near
public _ZNK20CTaskComplexCarDrive5CloneEv
public loc_63dcdc
public loc_63dcde
.text segment byte public use32 'CODE'
_ZNK20CTaskComplexCarDrive5CloneEv:
push -1
push offset _eh_handler_63dc90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63dcdc
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexCarDriveC2EP8CVehiclefii
jmp short loc_63dcde
loc_63dcdc:
xor eax, eax
loc_63dcde:
mov cl, byte ptr [esi + 01Ch]
mov byte ptr [eax + 01Ch], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
