.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F364__constructor:near
extern CheckTaskGoToPOINT:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bbb90:near
public sub_4bbb90
public loc_4bbc0a
public loc_4bbc0c
public loc_4bbc0f
.text segment byte public use32 'CODE'
sub_4bbb90:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bbb90
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [eax + 014h]
test edi, edi
mov ebp, ecx
je short loc_4bbc0f
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 046Ch]
test dh, 1
jne short loc_4bbc0f
mov ebx, dword ptr [eax + 018h]
cmp ebx, 1
je short loc_4bbc0f
mov esi, dword ptr [esp + 028h]
test esi, esi
je short loc_4bbc0f
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_4bbc0f
push 054h
add esi, 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_4bbc0a
push edi
push esi
push ebx
mov ecx, eax
call near ptr CTask_86F364__constructor
jmp short loc_4bbc0c
loc_4bbc0a:
xor eax, eax
loc_4bbc0c:
mov dword ptr [ebp + 024h], eax
loc_4bbc0f:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
