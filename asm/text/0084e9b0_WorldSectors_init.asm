.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern __vector_constructor:near
extern _atexit:near
extern dummy_564040:near
extern sub_563130:near
extern sub_856520:near
public WorldSectors_init
.text segment byte public use32 'CODE'
WorldSectors_init:
push offset sub_563130
push offset dummy_564040
push 03840h
push 8
push offset _ZN6CWorld11ms_aSectorsE
call near ptr __vector_constructor
push offset sub_856520
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
