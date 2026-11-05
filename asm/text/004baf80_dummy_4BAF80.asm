.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexInWater__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4baf80:near
public dummy_4BAF80
public loc_4bafbc
public loc_4bafbe
.text segment byte public use32 'CODE'
dummy_4BAF80:
push -1
push offset _eh_handler_4baf80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 0Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bafbc
mov ecx, eax
call near ptr CTaskComplexInWater__ctor
jmp short loc_4bafbe
loc_4bafbc:
xor eax, eax
loc_4bafbe:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 024h], eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
