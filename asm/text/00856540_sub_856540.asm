.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern __vector_destructor:near
extern sub_5631b0:near
public sub_856540
.text segment byte public use32 'CODE'
sub_856540:
push offset sub_5631b0
push 0100h
push 0Ch
push offset _ZN6CWorld17ms_aRepeatSectorsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
