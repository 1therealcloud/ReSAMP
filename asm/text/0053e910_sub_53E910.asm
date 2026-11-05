.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins18ms_weaponPedsForPCE:byte
extern sub_53e8d0:near
public _sub_53E910
.text segment byte public use32 'CODE'
_sub_53E910:
mov ecx, offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
jmp near ptr sub_53e8d0
db 090h,090h,090h,090h,090h,090h
.text ends
end
