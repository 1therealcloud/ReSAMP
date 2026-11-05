.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarAlign__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_649930:near
public CTaskSimpleCarAlign__clone
public loc_64998a
.text segment byte public use32 'CODE'
CTaskSimpleCarAlign__clone:
push -1
push offset _eh_handler_649930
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
je short loc_64998a
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 020h]
push ecx
push edx
mov edx, dword ptr [esi + 010h]
lea ecx, [esi + 014h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarAlign__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_64998a:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
