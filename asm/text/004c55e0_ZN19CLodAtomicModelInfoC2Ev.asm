.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfoC2Ev:near
extern _ZTV19CLodAtomicModelInfo:byte
public _ZN19CLodAtomicModelInfoC2Ev
.text segment byte public use32 'CODE'
_ZN19CLodAtomicModelInfoC2Ev:
push esi
mov esi, ecx
call near ptr _ZN14CBaseModelInfoC2Ev
xor eax, eax
mov word ptr [esi + 020h], ax
mov word ptr [esi + 022h], ax
mov dword ptr [esi], offset _ZTV19CLodAtomicModelInfo
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
