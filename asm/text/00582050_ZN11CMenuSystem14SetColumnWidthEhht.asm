.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem14SetColumnWidthEhht
.text segment byte public use32 'CODE'
_ZN11CMenuSystem14SetColumnWidthEhht:
movzx eax, word ptr [esp + 0Ch]
movzx ecx, byte ptr [esp + 4]
movzx edx, byte ptr [esp + 8]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ecx*4 + _ZN11CMenuSystem9MenuInUseE]
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + edx*4 + 03FCh]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
