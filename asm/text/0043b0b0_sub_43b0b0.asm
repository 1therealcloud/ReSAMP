.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern _ZN19CConversationForPed33IsPlayerInPositionForConversationEb:near
extern unk_9691d8:byte
extern unk_969368:byte
public sub_43b0b0
public loc_43b0c0
public loc_43b0dc
.text segment byte public use32 'CODE'
sub_43b0b0:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset _ZN14CConversations16m_aConversationsE
jmp short loc_43b0c0
nop
nop
nop
loc_43b0c0:
cmp dword ptr [eax], edx
je short loc_43b0dc
add eax, 01Ch
inc ecx
cmp eax, offset unk_969368
jl short loc_43b0c0
mov eax, dword ptr [esp + 8]
xor ecx, ecx
push eax
call near ptr _ZN19CConversationForPed33IsPlayerInPositionForConversationEb
ret
loc_43b0dc:
mov eax, dword ptr [esp + 8]
imul ecx, ecx, 01Ch
add ecx, offset unk_9691d8
push eax
call near ptr _ZN19CConversationForPed33IsPlayerInPositionForConversationEb
ret
.text ends
end
