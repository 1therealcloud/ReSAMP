.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfoC2Ev:near
extern _ZTV14CTimeModelInfo:byte
public _ZN14CTimeModelInfoC2Ev
.text segment byte public use32 'CODE'
_ZN14CTimeModelInfoC2Ev:
push esi
mov esi, ecx
call near ptr _ZN14CBaseModelInfoC2Ev
mov dword ptr [esi], offset _ZTV14CTimeModelInfo
mov word ptr [esi + 022h], 0FFFFh
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
