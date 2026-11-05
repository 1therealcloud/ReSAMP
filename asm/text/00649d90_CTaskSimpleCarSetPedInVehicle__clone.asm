.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_649d90:near
public CTaskSimpleCarSetPedInVehicle__clone
public loc_649dd8
public loc_649dda
.text segment byte public use32 'CODE'
CTaskSimpleCarSetPedInVehicle__clone:
push -1
push offset _eh_handler_649d90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 020h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_649dd8
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
jmp short loc_649dda
loc_649dd8:
xor eax, eax
loc_649dda:
mov dl, byte ptr [esi + 01Ch]
mov byte ptr [eax + 01Ch], dl
mov cl, byte ptr [esi + 01Dh]
mov byte ptr [eax + 01Dh], cl
mov dl, byte ptr [esi + 01Eh]
mov ecx, dword ptr [esp + 8]
mov byte ptr [eax + 01Eh], dl
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
