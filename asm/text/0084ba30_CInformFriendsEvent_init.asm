.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CInformFriendsEvent_obj:byte
extern _ZN19CInformFriendsEventC2Ev:near
extern _ZN19CInformFriendsEventD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_8561f0:near
public CInformFriendsEvent_init
.text segment byte public use32 'CODE'
CInformFriendsEvent_init:
push offset _ZN19CInformFriendsEventD2Ev
push offset _ZN19CInformFriendsEventC2Ev
push 8
push 0Ch
push offset CInformFriendsEvent_obj
call near ptr __vector_constructor
push offset sub_8561f0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
