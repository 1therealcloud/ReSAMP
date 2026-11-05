.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN19CAnimBlendHierarchyD2Ev:near
extern __vector_destructor:near
public sub_8562c0
.text segment byte public use32 'CODE'
sub_8562c0:
push offset _ZN19CAnimBlendHierarchyD2Ev
push 09C4h
push 018h
push offset _ZN12CAnimManager14ms_aAnimationsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
