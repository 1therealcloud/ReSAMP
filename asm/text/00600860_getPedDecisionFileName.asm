.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pedDecisionFileNames:byte
extern sprintf:near
public _getPedDecisionFileName
.text segment byte public use32 'CODE'
_getPedDecisionFileName:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _pedDecisionFileNames]
mov edx, dword ptr [esp + 8]
push ecx
push edx
call near ptr sprintf
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
