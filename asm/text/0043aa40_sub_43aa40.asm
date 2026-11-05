.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern unk_9691d8:byte
extern unk_969368:byte
public sub_43aa40
public loc_43aa50
public loc_43aa69
.text segment byte public use32 'CODE'
sub_43aa40:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset _ZN14CConversations16m_aConversationsE
jmp short loc_43aa50
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_43aa50:
cmp dword ptr [eax], edx
je short loc_43aa69
add eax, 01Ch
inc ecx
cmp eax, offset unk_969368
jl short loc_43aa50
mov cl, byte ptr [esp + 8]
xor eax, eax
mov byte ptr [eax + 018h], cl
ret
loc_43aa69:
mov al, byte ptr [esp + 8]
imul ecx, ecx, 01Ch
add ecx, offset unk_9691d8
mov byte ptr [ecx + 018h], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
