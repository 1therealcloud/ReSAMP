.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ae90:byte
public sub_782186
.text segment byte public use32 'CODE'
sub_782186:
mov eax, ecx
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax + 4], 2
mov dword ptr [eax], offset unk_87ae90
ret
.text ends
end
