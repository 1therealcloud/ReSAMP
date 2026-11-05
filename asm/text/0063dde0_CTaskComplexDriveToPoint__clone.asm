.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63dde0:near
public CTaskComplexDriveToPoint__clone
public loc_63de46
.text segment byte public use32 'CODE'
CTaskComplexDriveToPoint__clone:
push -1
push offset _eh_handler_63dde0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63de46
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 034h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 030h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 024h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63de46:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
