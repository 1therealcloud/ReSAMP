.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_820d5d
.text segment byte public use32 'CODE'
sub_820d5d:
mov eax, dword ptr [esp + 4]
lea eax, [eax + 0400000h]
ret
.text ends
end
