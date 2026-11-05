.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ae80:byte
public sub_781f90
.text segment byte public use32 'CODE'
sub_781f90:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], 1
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87ae80
mov dword ptr [eax + 010h], ecx
ret
.text ends
end
