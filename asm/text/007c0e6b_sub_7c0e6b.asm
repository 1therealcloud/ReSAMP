.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c0b37:near
public sub_7c0e6b
.text segment byte public use32 'CODE'
sub_7c0e6b:
femms
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
call near ptr sub_7c0b37
femms
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
