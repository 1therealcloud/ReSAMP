.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8706A0__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_682da0:near
public CTask_8706A0__clone
public loc_682df1
public loc_682df3
.text segment byte public use32 'CODE'
CTask_8706A0__clone:
push -1
push offset _eh_handler_682da0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 020h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_682df1
mov edx, dword ptr [esi + 014h]
xor ecx, ecx
mov cx, word ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 0Ch]
push ecx
mov ecx, eax
push edx
call near ptr CTask_8706A0__constructor
jmp short loc_682df3
loc_682df1:
xor eax, eax
loc_682df3:
mov cl, byte ptr [esi + 01Ah]
mov byte ptr [eax + 01Ah], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
