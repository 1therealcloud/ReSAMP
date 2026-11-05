.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_780c19
.text segment byte public use32 'CODE'
sub_780c19:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 8]
ret 4
.text ends
end
