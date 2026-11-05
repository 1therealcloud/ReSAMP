.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_563190:near
extern sub_5631b0:near
extern sub_856540:near
public WorldRepeatSectors_init
.text segment byte public use32 'CODE'
WorldRepeatSectors_init:
push offset sub_5631b0
push offset sub_563190
push 0100h
push 0Ch
push offset _ZN6CWorld17ms_aRepeatSectorsE
call near ptr __vector_constructor
push offset sub_856540
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
