.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CAtomicModelInfoC2Ev:near
extern _ZN16CAtomicModelInfoD2Ev:near
extern __vector_constructor:near
public _ZN6CStoreI16CAtomicModelInfoLi14000EEC2Ev
.text segment byte public use32 'CODE'
_ZN6CStoreI16CAtomicModelInfoLi14000EEC2Ev:
push esi
push offset _ZN16CAtomicModelInfoD2Ev
push offset _ZN16CAtomicModelInfoC2Ev
push 036B0h
mov esi, ecx
push 020h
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
