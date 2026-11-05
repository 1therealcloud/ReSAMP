.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_wander__constructor:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_870148:byte
extern _eh_handler_673c80:near
public CTask_870148__clone
public loc_673ce1
.text segment byte public use32 'CODE'
CTask_870148__clone:
push -1
push offset _eh_handler_673c80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 03Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_673ce1
mov al, byte ptr [edi + 024h]
mov edx, dword ptr [edi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [edi + 010h]
and eax, 0FFFFFF01h
push eax
push ecx
push edx
mov ecx, esi
call near ptr CTask_wander__constructor
mov dword ptr [esi], offset __vt__CTask_870148
mov dword ptr [esi + 038h], 0
mov eax, esi
loc_673ce1:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
