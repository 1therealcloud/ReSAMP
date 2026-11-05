.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FB5C__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bc1d0:near
public dummy_4BC1D0
public loc_4bc20e
public loc_4bc210
.text segment byte public use32 'CODE'
dummy_4BC1D0:
push -1
push offset _eh_handler_4bc1d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 014h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bc20e
push 0
mov ecx, eax
call near ptr CTask_86FB5C__constructor
jmp short loc_4bc210
loc_4bc20e:
xor eax, eax
loc_4bc210:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 024h], eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
