.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870010__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9d40:near
public sub_4b9d40
public loc_4b9da9
public loc_4b9dae
public loc_4b9db5
.text segment byte public use32 'CODE'
sub_4b9d40:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9d40
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi]
mov ebp, ecx
push edi
mov ecx, esi
call dword ptr [eax + 028h]
test eax, eax
je short loc_4b9db5
movsx eax, word ptr [esi + 0Eh]
cmp eax, 0C8h
lea ebx, [esi + 020h]
je short loc_4b9dae
cmp eax, 03A7h
jne short loc_4b9db5
push 01Ch
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 020h], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 018h], eax
je short loc_4b9da9
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
push eax
push ebx
mov ecx, edi
call near ptr CTask_870010__constructor
loc_4b9da9:
mov dword ptr [ebp + 024h], eax
jmp short loc_4b9db5
loc_4b9dae:
mov dword ptr [ebp + 024h], 0
loc_4b9db5:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
