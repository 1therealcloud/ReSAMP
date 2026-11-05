.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CDamageAtomicModelInfoC2Ev:near
extern _ZN22CDamageAtomicModelInfoD2Ev:near
extern __vector_constructor:near
public _ZN6CStoreI22CDamageAtomicModelInfoLi70EEC2Ev
.text segment byte public use32 'CODE'
_ZN6CStoreI22CDamageAtomicModelInfoLi70EEC2Ev:
push esi
push offset _ZN22CDamageAtomicModelInfoD2Ev
push offset _ZN22CDamageAtomicModelInfoC2Ev
push 046h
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
