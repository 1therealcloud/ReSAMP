.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern unk_87adc0:byte
public sub_780bab
.text segment byte public use32 'CODE'
sub_780bab:
push dword ptr [ecx + 0Ch]
mov dword ptr [ecx], offset unk_87adc0
call near ptr _ZdlPv
pop ecx
ret
.text ends
end
