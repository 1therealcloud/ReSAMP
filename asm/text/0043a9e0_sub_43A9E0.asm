.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern unk_9691d8:byte
extern unk_969368:byte
public _sub_43A9E0
public loc_43a9f0
public loc_43aa03
.text segment byte public use32 'CODE'
_sub_43A9E0:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset _ZN14CConversations16m_aConversationsE
jmp short loc_43a9f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_43a9f0:
cmp dword ptr [ecx], edx
je short loc_43aa03
add ecx, 01Ch
inc eax
cmp ecx, offset unk_969368
jl short loc_43a9f0
xor eax, eax
ret
loc_43aa03:
imul eax, eax, 01Ch
add eax, offset unk_9691d8
ret
db 090h,090h,090h,090h
.text ends
end
