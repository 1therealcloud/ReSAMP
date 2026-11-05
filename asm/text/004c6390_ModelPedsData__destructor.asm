.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedModelInfoD2Ev:near
extern __vector_destructor:near
public ModelPedsData__destructor
.text segment byte public use32 'CODE'
ModelPedsData__destructor:
push offset _ZN13CPedModelInfoD2Ev
push 0116h
push 044h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
