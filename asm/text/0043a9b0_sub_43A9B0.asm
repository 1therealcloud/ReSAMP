.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern unk_9691d8:byte
extern unk_969368:byte
public _sub_43A9B0
public loc_43a9b7
public loc_43a9cb
.text segment byte public use32 'CODE'
_sub_43A9B0:
xor eax, eax
mov ecx, offset _ZN14CConversations16m_aConversationsE
loc_43a9b7:
cmp dword ptr [ecx], 0
je short loc_43a9cb
add ecx, 01Ch
inc eax
cmp ecx, offset unk_969368
jl short loc_43a9b7
xor eax, eax
ret
loc_43a9cb:
imul eax, eax, 01Ch
add eax, offset unk_9691d8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
