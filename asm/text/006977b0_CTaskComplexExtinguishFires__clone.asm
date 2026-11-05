.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskComplexExtinguishFires:byte
extern _eh_handler_6977b0:near
public CTaskComplexExtinguishFires__clone
public loc_697809
.text segment byte public use32 'CODE'
CTaskComplexExtinguishFires__clone:
push -1
push offset _eh_handler_6977b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_697809
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset __vt__CTaskComplexExtinguishFires
mov dword ptr [esi + 0Ch], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_697809:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
