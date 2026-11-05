.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af60:byte
public sub_7835c3
.text segment byte public use32 'CODE'
sub_7835c3:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], 0Eh
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87af60
mov dword ptr [eax + 030h], ecx
ret
.text ends
end
