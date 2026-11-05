.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CTaskSimplePlayHandSignalAnimC2E11AnimationIdfhb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_61b980:near
public _ZNK29CTaskSimplePlayHandSignalAnim5CloneEv
public loc_61b9e4
.text segment byte public use32 'CODE'
_ZNK29CTaskSimplePlayHandSignalAnim5CloneEv:
push -1
push offset _eh_handler_61b980
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_61b9e4
xor ecx, ecx
mov cl, byte ptr [esi + 0Ch]
and cl, 4
shr cl, 2
xor edx, edx
mov dl, byte ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN29CTaskSimplePlayHandSignalAnimC2E11AnimationIdfhb
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_61b9e4:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
