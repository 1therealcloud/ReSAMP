.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN5CTasknwEj:near
extern _eh_handler_649f50:near
public _ZNK23CTaskSimpleCarSetPedOut5CloneEv
public loc_649f9a
public loc_649f9c
.text segment byte public use32 'CODE'
_ZNK23CTaskSimpleCarSetPedOut5CloneEv:
push -1
push offset _eh_handler_649f50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 018h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_649f9a
mov edx, dword ptr [esi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 8]
push edx
push ecx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
jmp short loc_649f9c
loc_649f9a:
xor eax, eax
loc_649f9c:
mov dl, byte ptr [esi + 011h]
mov byte ptr [eax + 011h], dl
mov cl, byte ptr [esi + 012h]
mov byte ptr [eax + 012h], cl
mov dl, byte ptr [esi + 013h]
mov byte ptr [eax + 013h], dl
mov cl, byte ptr [esi + 014h]
mov byte ptr [eax + 014h], cl
mov dl, byte ptr [esi + 015h]
mov ecx, dword ptr [esp + 8]
mov byte ptr [eax + 015h], dl
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
