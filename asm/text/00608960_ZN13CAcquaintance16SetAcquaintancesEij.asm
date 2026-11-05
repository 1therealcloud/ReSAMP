.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CAcquaintance16SetAcquaintancesEij
.text segment byte public use32 'CODE'
_ZN13CAcquaintance16SetAcquaintancesEij:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + edx*4], eax
ret 8
db 090h,090h
.text ends
end
