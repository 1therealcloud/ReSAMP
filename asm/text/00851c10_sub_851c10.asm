.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d2d4:byte
extern unk_c16f14:byte
public sub_851c10
.text segment byte public use32 'CODE'
sub_851c10:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d2d4]
fstp dword ptr ds:[unk_c16f14]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
