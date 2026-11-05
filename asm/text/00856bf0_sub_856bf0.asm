.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CWaterCannonD2Ev:near
extern _ZN13CWaterCannons8aCannonsE:byte
extern __vector_destructor:near
public sub_856bf0
.text segment byte public use32 'CODE'
sub_856bf0:
push offset _ZN12CWaterCannonD2Ev
push 3
push 03CCh
push offset _ZN13CWaterCannons8aCannonsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
