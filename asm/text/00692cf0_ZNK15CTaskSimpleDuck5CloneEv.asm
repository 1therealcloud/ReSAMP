.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN5CTasknwEj:near
extern _eh_handler_692cf0:near
public _ZNK15CTaskSimpleDuck5CloneEv
public loc_692d4e
.text segment byte public use32 'CODE'
_ZNK15CTaskSimpleDuck5CloneEv:
push -1
push offset _eh_handler_692cf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 028h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_692d4e
xor ecx, ecx
mov cx, word ptr [esi + 0Eh]
xor edx, edx
mov dx, word ptr [esi + 0Ch]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692d4e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
