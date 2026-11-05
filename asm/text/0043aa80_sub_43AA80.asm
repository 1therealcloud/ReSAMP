.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern unk_9691d8:byte
extern unk_969368:byte
public _sub_43AA80
public loc_43aa90
public loc_43aaa5
.text segment byte public use32 'CODE'
_sub_43AA80:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset _ZN14CConversations16m_aConversationsE
jmp short loc_43aa90
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_43aa90:
cmp dword ptr [eax], edx
je short loc_43aaa5
add eax, 01Ch
inc ecx
cmp eax, offset unk_969368
jl short loc_43aa90
xor eax, eax
mov eax, dword ptr [eax + 014h]
ret
loc_43aaa5:
imul ecx, ecx, 01Ch
add ecx, offset unk_9691d8
mov eax, dword ptr [ecx + 014h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
