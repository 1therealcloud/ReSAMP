.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_820cb0
.text segment byte public use32 'CODE'
sub_820cb0:
mov eax, dword ptr [esp + 4]
sub eax, dword ptr [esp + 8]
sar eax, 2
ret
.text ends
end
