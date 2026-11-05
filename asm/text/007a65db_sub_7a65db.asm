.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a65db
.text segment byte public use32 'CODE'
sub_7a65db:
mov edx, dword ptr [ecx + 0ACh]
mov eax, dword ptr [ecx + 0A0h]
mov ecx, dword ptr [ecx + 0A4h]
sub ecx, edx
dec ecx
lea eax, [eax + edx*4]
shl ecx, 018h
or dword ptr [eax], ecx
xor eax, eax
ret
.text ends
end
