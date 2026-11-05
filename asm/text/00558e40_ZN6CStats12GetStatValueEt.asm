.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats14StatTypesFloatE:byte
extern unk_b78e20:byte
public _ZN6CStats12GetStatValueEt
public loc_558e56
.text segment byte public use32 'CODE'
_ZN6CStats12GetStatValueEt:
mov ax, word ptr [esp + 4]
db 066h,03Dh,052h,00h ; cmp ax, 0x52
jae short loc_558e56
movzx eax, ax
fld dword ptr [eax*4 + _ZN6CStats14StatTypesFloatE]
ret
loc_558e56:
movzx ecx, ax
fild dword ptr [ecx*4 + unk_b78e20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
