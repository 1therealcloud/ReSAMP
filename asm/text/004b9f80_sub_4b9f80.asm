.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E7FC__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9f80:near
public sub_4b9f80
public loc_4b9fd5
public loc_4b9fd7
public loc_4b9fda
.text segment byte public use32 'CODE'
sub_4b9f80:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9f80
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne short loc_4b9fda
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [ecx + 0Ch]
test esi, esi
je short loc_4b9fda
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b9fd5
push esi
mov ecx, eax
call near ptr CTask_86E7FC__constructor
jmp short loc_4b9fd7
loc_4b9fd5:
xor eax, eax
loc_4b9fd7:
mov dword ptr [edi + 024h], eax
loc_4b9fda:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h
.text ends
end
