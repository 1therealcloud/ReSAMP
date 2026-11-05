.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern _ZN14CConversations18m_AwkwardSayStatusE:byte
extern unk_9691d0:byte
extern unk_969368:byte
extern unk_969578:byte
extern unk_969a28:byte
public _ZN14CConversations5ClearEv
public loc_43a7bc
public loc_43a7db
.text segment byte public use32 'CODE'
_ZN14CConversations5ClearEv:
or edx, 0FFFFFFFFh
mov eax, offset _ZN14CConversations16m_aConversationsE
xor ecx, ecx
lea ebx, [ebx]
loc_43a7bc:
mov dword ptr [eax - 8], edx
mov dword ptr [eax - 4], edx
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
add eax, 01Ch
cmp eax, offset unk_969368
jl short loc_43a7bc
mov eax, offset unk_969578
lea ecx, [ecx]
loc_43a7db:
mov byte ptr [eax - 8], cl
mov word ptr [eax + 2], dx
mov word ptr [eax], dx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 4], ecx
add eax, 018h
cmp eax, offset unk_969a28
jl short loc_43a7db
mov byte ptr ds:[unk_9691d0], cl
mov dword ptr ds:[_ZN14CConversations18m_AwkwardSayStatusE], ecx
ret
add al, 0C3h
cld
db 0FFh,098h,090h,090h,090h,090h ; call ptr [eax - 0x6f6f6f70]
nop
nop
.text ends
end
