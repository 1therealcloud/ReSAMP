.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CWaterCannonC2Ev:near
extern _ZN12CWaterCannonD2Ev:near
extern _ZN13CWaterCannons8aCannonsE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856bf0:near
public WaterCannons_init
.text segment byte public use32 'CODE'
WaterCannons_init:
push offset _ZN12CWaterCannonD2Ev
push offset _ZN12CWaterCannonC2Ev
push 3
push 03CCh
push offset _ZN13CWaterCannons8aCannonsE
call near ptr __vector_constructor
push offset sub_856bf0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
