.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_820d18
.text segment byte public use32 'CODE'
sub_820d18:
mov eax, dword ptr [ecx + 03Ch]
add eax, ecx
ret
.text ends
end
