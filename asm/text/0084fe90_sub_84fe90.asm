.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_867188:byte
extern unk_bc1c64:byte
public sub_84fe90
.text segment byte public use32 'CODE'
sub_84fe90:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_867188]
fstp dword ptr ds:[unk_bc1c64]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
