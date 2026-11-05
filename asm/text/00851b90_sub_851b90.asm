.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2d4:byte
extern unk_c16f04:byte
public sub_851b90
.text segment byte public use32 'CODE'
sub_851b90:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d2d4]
fstp dword ptr ds:[unk_c16f04]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
