.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CLodAtomicModelInfoC2Ev:near
extern _ZN19CLodAtomicModelInfoD2Ev:near
extern __vector_constructor:near
public lodAtomicModels_init2
.text segment byte public use32 'CODE'
lodAtomicModels_init2:
push esi
push offset _ZN19CLodAtomicModelInfoD2Ev
push offset _ZN19CLodAtomicModelInfoC2Ev
push 1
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
