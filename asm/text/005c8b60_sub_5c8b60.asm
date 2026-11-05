.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5c8b60
.text segment byte public use32 'CODE'
sub_5c8b60:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 088h], 0
ret
db 090h
.text ends
end
