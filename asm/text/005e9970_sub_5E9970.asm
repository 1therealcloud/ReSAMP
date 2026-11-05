.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9970
.text segment byte public use32 'CODE'
_sub_5E9970:
mov eax, dword ptr [ecx]
mov ecx, dword ptr [esp + 4]
sub eax, dword ptr [ecx]
neg eax
sbb eax, eax
inc eax
ret 4
.text ends
end
