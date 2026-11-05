.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _eh_handler_623370:near
public _ZNK25CTaskComplexKillPedOnFoot5CloneEv
public loc_6233c5
public loc_6233c7
.text segment byte public use32 'CODE'
_ZNK25CTaskComplexKillPedOnFoot5CloneEv:
push -1
push offset _eh_handler_623370
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 038h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6233c5
movsx ecx, byte ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 028h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_6233c7
loc_6233c5:
xor eax, eax
loc_6233c7:
mov dl, byte ptr [esi + 0Ch]
mov cl, byte ptr [eax + 0Ch]
xor cl, dl
mov dl, byte ptr [eax + 0Ch]
and cl, 010h
xor dl, cl
mov byte ptr [eax + 0Ch], dl
mov cl, dl
mov dl, byte ptr [esi + 0Ch]
xor dl, cl
and dl, 020h
xor dl, cl
mov ecx, dword ptr [esp + 8]
mov byte ptr [eax + 0Ch], dl
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
