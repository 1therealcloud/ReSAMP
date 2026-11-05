.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e11e0:near
public sub_7d34d0
.text segment byte public use32 'CODE'
sub_7d34d0:
mov eax, dword ptr [esp + 4]
add eax, 074h
mov dword ptr [esp + 4], eax
jmp near ptr sub_7e11e0
.text ends
end
