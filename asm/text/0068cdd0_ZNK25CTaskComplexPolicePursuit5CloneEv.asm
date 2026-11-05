.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV25CTaskComplexPolicePursuit:byte
extern _eh_handler_68cdd0:near
public _ZNK25CTaskComplexPolicePursuit5CloneEv
public loc_68ce3a
.text segment byte public use32 'CODE'
_ZNK25CTaskComplexPolicePursuit5CloneEv:
push -1
push offset _eh_handler_68cdd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_68ce3a
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esi + 0Ch]
and al, 0FCh
or al, 4
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset _ZTV25CTaskComplexPolicePursuit
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 014h], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_68ce3a:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
