.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfoC2Ev:near
extern _ZTV16CAtomicModelInfo:byte
public _ZN16CAtomicModelInfoC2Ev
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfoC2Ev:
push esi
mov esi, ecx
call near ptr _ZN14CBaseModelInfoC2Ev
mov dword ptr [esi], offset _ZTV16CAtomicModelInfo
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
