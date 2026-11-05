.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTimeModelInfoC2Ev:near
extern _ZN14CTimeModelInfoD2Ev:near
extern __vector_constructor:near
public ModelTobjData__constructor
.text segment byte public use32 'CODE'
ModelTobjData__constructor:
push esi
push offset _ZN14CTimeModelInfoD2Ev
push offset _ZN14CTimeModelInfoC2Ev
push 0A9h
mov esi, ecx
push 024h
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
