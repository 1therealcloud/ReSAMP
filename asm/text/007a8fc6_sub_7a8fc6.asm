.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a8fc6
public loc_7a8ff2
.text segment byte public use32 'CODE'
sub_7a8fc6:
mov eax, dword ptr [ecx + 030h]
and eax, 0FFFFh
cmp eax, 0200h
jb short loc_7a8ff2
mov edx, dword ptr [ecx + 0ACh]
mov eax, dword ptr [ecx + 0A0h]
mov ecx, dword ptr [ecx + 0A4h]
sub ecx, edx
dec ecx
lea eax, [eax + edx*4]
shl ecx, 018h
or dword ptr [eax], ecx
loc_7a8ff2:
xor eax, eax
ret
.text ends
end
