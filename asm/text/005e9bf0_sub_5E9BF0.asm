.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9BF0
.text segment byte public use32 'CODE'
_sub_5E9BF0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx]
sub ecx, edx
mov eax, 02AAAAAABh
imul ecx
mov eax, edx
sar eax, 1
mov ecx, eax
shr ecx, 01Fh
add eax, ecx
ret 4
db 090h
.text ends
end
