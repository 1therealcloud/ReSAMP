.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CIfpAnimations__constructor:near
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN19CAnimBlendHierarchyD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_8562c0:near
public AnimBlendHierarchy_init
.text segment byte public use32 'CODE'
AnimBlendHierarchy_init:
push offset _ZN19CAnimBlendHierarchyD2Ev
push offset CIfpAnimations__constructor
push 09C4h
push 018h
push offset _ZN12CAnimManager14ms_aAnimationsE
call near ptr __vector_constructor
push offset sub_8562c0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
