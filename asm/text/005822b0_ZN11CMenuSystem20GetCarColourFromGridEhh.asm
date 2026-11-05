.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem20GetCarColourFromGridEhh
.text segment byte public use32 'CODE'
_ZN11CMenuSystem20GetCarColourFromGridEhh:
movzx eax, byte ptr [esp + 4]
movzx ecx, byte ptr [esp + 8]
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [ecx + edx*1]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
