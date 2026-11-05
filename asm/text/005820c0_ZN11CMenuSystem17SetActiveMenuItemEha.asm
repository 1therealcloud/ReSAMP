.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem17SetActiveMenuItemEha
.text segment byte public use32 'CODE'
_ZN11CMenuSystem17SetActiveMenuItemEha:
movzx eax, byte ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 0415h], dl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
