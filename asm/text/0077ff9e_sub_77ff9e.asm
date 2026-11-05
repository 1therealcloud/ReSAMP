.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_77ff9e
.text segment byte public use32 'CODE'
sub_77ff9e:
mov eax, dword ptr [esp + 4]
inc dword ptr [eax + 4]
mov eax, dword ptr [eax + 4]
ret 4
.text ends
end
