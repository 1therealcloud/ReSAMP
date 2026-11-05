.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern sub_43a710:near
extern unk_969368:byte
extern unk_969570:byte
public _ZN14CConversations24RemoveConversationForPedEP4CPed
public loc_43a971
public loc_43a995
.text segment byte public use32 'CODE'
_ZN14CConversations24RemoveConversationForPedEP4CPed:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
or edi, 0FFFFFFFFh
mov edx, offset _ZN14CConversations16m_aConversationsE
xor esi, esi
loc_43a971:
cmp dword ptr [edx], ebx
jne short loc_43a995
mov eax, dword ptr [edx - 8]
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + unk_969570]
call near ptr sub_43a710
mov dword ptr [edx - 8], edi
mov dword ptr [edx - 4], edi
mov dword ptr [edx], esi
mov dword ptr [edx + 8], esi
mov dword ptr [edx + 4], esi
loc_43a995:
add edx, 01Ch
cmp edx, offset unk_969368
jl short loc_43a971
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
