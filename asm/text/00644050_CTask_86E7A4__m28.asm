.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63b500:near
extern sub_640be0:near
public CTask_86E7A4__m28
public loc_644099
.text segment byte public use32 'CODE'
CTask_86E7A4__m28:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
mov ebx, ecx
call dword ptr [eax + 010h]
cmp eax, 02C5h
jne short loc_644099
mov ecx, esi
call near ptr sub_63b500
mov edi, dword ptr [esp + 010h]
cmp eax, edi
jne short loc_644099
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_644099
push edi
push 02C0h
mov ecx, esi
call near ptr sub_640be0
pop edi
pop esi
pop ebx
ret 4
loc_644099:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
