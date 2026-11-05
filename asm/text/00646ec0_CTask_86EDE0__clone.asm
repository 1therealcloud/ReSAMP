.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86EDE0__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_646ec0:near
public CTask_86EDE0__clone
public loc_646f24
.text segment byte public use32 'CODE'
CTask_86EDE0__clone:
push -1
push offset _eh_handler_646ec0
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
je short loc_646f24
mov edx, dword ptr [esi + 8]
mov esi, dword ptr [esi + 0Ch]
push ebx
mov ebx, dword ptr [esi + 0Ch]
mov esi, dword ptr [esi + 8]
push edi
mov edi, dword ptr [edx + 8]
push edi
add edx, 0Ch
push edx
push ebx
push esi
mov ecx, eax
call near ptr CTask_86EDE0__constructor
pop edi
pop ebx
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_646f24:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
