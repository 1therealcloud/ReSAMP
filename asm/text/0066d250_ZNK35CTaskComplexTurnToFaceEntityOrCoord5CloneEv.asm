.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2ERK7CVectorff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66d250:near
public _ZNK35CTaskComplexTurnToFaceEntityOrCoord5CloneEv
public loc_66d2ad
public loc_66d2e8
.text segment byte public use32 'CODE'
_ZNK35CTaskComplexTurnToFaceEntityOrCoord5CloneEv:
push -1
push offset _eh_handler_66d250
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
test al, al
push 028h
je short loc_66d2ad
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66d2e8
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66d2ad:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_66d2e8
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
push edx
push ecx
add esi, 014h
push esi
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2ERK7CVectorff
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66d2e8:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
