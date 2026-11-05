.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV14CBaseModelInfo:byte
public _ZN14CBaseModelInfoC2Ev
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfoC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV14CBaseModelInfo
mov word ptr [eax + 8], 0
mov word ptr [eax + 0Ah], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
