.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CInformFriendsEvent_obj:byte
extern _ZN19CInformFriendsEventD2Ev:near
extern __vector_destructor:near
public sub_8561f0
.text segment byte public use32 'CODE'
sub_8561f0:
push offset _ZN19CInformFriendsEventD2Ev
push 8
push 0Ch
push offset CInformFriendsEvent_obj
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
