.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12COctTreeBaseC2Ev:near
extern _atexit:near
extern _sub_856690:near
extern unk_bc1290:byte
public sub_84fe20
.text segment byte public use32 'CODE'
sub_84fe20:
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBaseC2Ev
push offset _sub_856690
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
