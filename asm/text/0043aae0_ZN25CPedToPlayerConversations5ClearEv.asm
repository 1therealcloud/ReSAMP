.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4e3960:near
extern unk_9691b4:byte
extern unk_9691c0:byte
extern unk_969a20:byte
public _ZN25CPedToPlayerConversations5ClearEv
public loc_43aaf7
.text segment byte public use32 'CODE'
_ZN25CPedToPlayerConversations5ClearEv:
mov eax, dword ptr ds:[unk_969a20]
push esi
xor esi, esi
cmp eax, esi
je short loc_43aaf7
call near ptr sub_4e3960
mov dword ptr ds:[unk_969a20], esi
loc_43aaf7:
mov dword ptr ds:[unk_9691c0], esi
mov dword ptr ds:[unk_9691b4], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
