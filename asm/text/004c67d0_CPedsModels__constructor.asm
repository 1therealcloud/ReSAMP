.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedModelInfoC2Ev:near
extern _ZN13CPedModelInfoD2Ev:near
extern __vector_constructor:near
public CPedsModels__constructor
.text segment byte public use32 'CODE'
CPedsModels__constructor:
push esi
push offset _ZN13CPedModelInfoD2Ev
push offset _ZN13CPedModelInfoC2Ev
push 0116h
mov esi, ecx
push 044h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov dword ptr [esi], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
