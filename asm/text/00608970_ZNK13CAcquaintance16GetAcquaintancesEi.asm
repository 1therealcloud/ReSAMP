.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK13CAcquaintance16GetAcquaintancesEi
.text segment byte public use32 'CODE'
_ZNK13CAcquaintance16GetAcquaintancesEi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [ecx + eax*4]
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
