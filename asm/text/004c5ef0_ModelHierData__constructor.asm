.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfoC2Ev:near
extern _ZN15CClumpModelInfoD2Ev:near
extern __vector_constructor:near
public ModelHierData__constructor
.text segment byte public use32 'CODE'
ModelHierData__constructor:
push esi
push offset _ZN15CClumpModelInfoD2Ev
push offset _ZN15CClumpModelInfoC2Ev
push 05Ch
mov esi, ecx
push 024h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov dword ptr [esi], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
