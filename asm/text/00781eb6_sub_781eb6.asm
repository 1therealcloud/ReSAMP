.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ae70:byte
public sub_781eb6
.text segment byte public use32 'CODE'
sub_781eb6:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
and dword ptr [eax + 8], 0
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax], offset unk_87ae70
mov dword ptr [eax + 4], ecx
ret 4
.text ends
end
