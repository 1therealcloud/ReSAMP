.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CInformFriendsEventQueue5FlushEv:near
public _ZN24CInformFriendsEventQueue4InitEv
.text segment byte public use32 'CODE'
_ZN24CInformFriendsEventQueue4InitEv:
jmp near ptr _ZN24CInformFriendsEventQueue5FlushEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
