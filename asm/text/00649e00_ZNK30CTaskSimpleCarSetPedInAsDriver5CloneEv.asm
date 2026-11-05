.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:near
extern _ZN5CTasknwEj:near
extern _eh_handler_649e00:near
public _ZNK30CTaskSimpleCarSetPedInAsDriver5CloneEv
public loc_649e44
public loc_649e46
.text segment byte public use32 'CODE'
_ZNK30CTaskSimpleCarSetPedInAsDriver5CloneEv:
push -1
push offset _eh_handler_649e00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 01Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_649e44
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
jmp short loc_649e46
loc_649e44:
xor eax, eax
loc_649e46:
mov cl, byte ptr [esi + 018h]
mov byte ptr [eax + 018h], cl
mov dl, byte ptr [esi + 019h]
mov byte ptr [eax + 019h], dl
mov cl, byte ptr [esi + 01Ah]
mov byte ptr [eax + 01Ah], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
