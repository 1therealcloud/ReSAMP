.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87adc0:byte
public sub_780e74
.text segment byte public use32 'CODE'
sub_780e74:
mov eax, ecx
and dword ptr [eax + 0Ch], 0
and dword ptr [eax + 8], 0
mov dword ptr [eax], offset unk_87adc0
mov dword ptr [eax + 4], 1
ret
.text ends
end
