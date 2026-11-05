.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_5E9BD0
.text segment byte public use32 'CODE'
_sub_5E9BD0:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZdlPv
pop ecx
ret 8
db 090h,090h
.text ends
end
