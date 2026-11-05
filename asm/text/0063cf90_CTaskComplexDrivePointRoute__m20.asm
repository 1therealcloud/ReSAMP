.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63cf90:near
public CTaskComplexDrivePointRoute__m20
public loc_63d010
.text segment byte public use32 'CODE'
CTaskComplexDrivePointRoute__m20:
push -1
push offset _eh_handler_63cf90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 010h]
inc eax
mov dword ptr [esi + 028h], eax
cmp eax, dword ptr [ecx]
je short loc_63d010
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63d010
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
push edx
mov edx, dword ptr [esi + 028h]
lea ecx, [edx + edx*2]
mov edx, dword ptr [esi + 010h]
lea ecx, [edx + ecx*4 + 4]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_63d010:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
