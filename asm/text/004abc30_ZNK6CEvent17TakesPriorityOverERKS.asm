.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK6CEvent17TakesPriorityOverERKS_
.text segment byte public use32 'CODE'
_ZNK6CEvent17TakesPriorityOverERKS_:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax + 8]
mov edx, dword ptr [esi]
mov ecx, esi
mov edi, eax
call dword ptr [edx + 8]
xor ecx, ecx
cmp eax, edi
setge cl
pop edi
mov al, cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
