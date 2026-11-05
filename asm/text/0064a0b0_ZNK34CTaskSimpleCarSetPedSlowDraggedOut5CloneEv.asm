.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei:near
extern _ZN5CTasknwEj:near
extern _eh_handler_64a0b0:near
public _ZNK34CTaskSimpleCarSetPedSlowDraggedOut5CloneEv
public loc_64a102
.text segment byte public use32 'CODE'
_ZNK34CTaskSimpleCarSetPedSlowDraggedOut5CloneEv:
push -1
push offset _eh_handler_64a0b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 010h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_64a102
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 8]
push ecx
push edx
mov ecx, eax
call near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_64a102:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
