.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPed18RestoreHeadingRateEv
.text segment byte public use32 'CODE'
_ZN4CPed18RestoreHeadingRateEv:
mov eax, dword ptr [ecx + 059Ch]
mov edx, dword ptr [eax + 020h]
mov dword ptr [ecx + 0560h], edx
ret
.text ends
end
