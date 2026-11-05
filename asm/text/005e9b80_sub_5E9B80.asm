.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9B80
.text segment byte public use32 'CODE'
_sub_5E9B80:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx]
sub ecx, edx
mov eax, 066666667h
imul ecx
mov eax, edx
sar eax, 3
mov ecx, eax
shr ecx, 01Fh
add eax, ecx
ret 4
.text ends
end
