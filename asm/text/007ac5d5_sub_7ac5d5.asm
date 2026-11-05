.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ac441:near
public sub_7ac5d5
public loc_7ac5de
.text segment byte public use32 'CODE'
sub_7ac5d5:
push dword ptr [esp + 4]
call near ptr sub_7ac441
loc_7ac5de:
pop ecx
.text ends
end
