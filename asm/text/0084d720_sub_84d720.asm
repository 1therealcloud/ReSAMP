.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CIdleCam4InitEv:near
extern _ZN8CIdleCamD2Ev:near
extern _atexit:near
extern gIdleCam:byte
public sub_84d720
.text segment byte public use32 'CODE'
sub_84d720:
mov ecx, offset gIdleCam
call near ptr _ZN8CIdleCam4InitEv
push offset _ZN8CIdleCamD2Ev
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
