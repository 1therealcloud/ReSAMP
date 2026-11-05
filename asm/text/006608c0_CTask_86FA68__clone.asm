.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86FA68:byte
extern _eh_handler_6608c0:near
public CTask_86FA68__clone
public loc_66090b
public loc_66090d
.text segment byte public use32 'CODE'
CTask_86FA68__clone:
push -1
push offset _eh_handler_6608c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 0Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_66090b
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTask_86FA68
mov byte ptr [esi + 8], 0
mov eax, esi
jmp short loc_66090d
loc_66090b:
xor eax, eax
loc_66090d:
mov cl, byte ptr [edi + 8]
mov byte ptr [eax + 8], cl
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
