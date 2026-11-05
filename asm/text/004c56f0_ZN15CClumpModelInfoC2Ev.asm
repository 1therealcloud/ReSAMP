.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfoC2Ev:near
extern _ZTV15CClumpModelInfo:byte
public _ZN15CClumpModelInfoC2Ev
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfoC2Ev:
push esi
mov esi, ecx
call near ptr _ZN14CBaseModelInfoC2Ev
mov dword ptr [esi], offset _ZTV15CClumpModelInfo
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
