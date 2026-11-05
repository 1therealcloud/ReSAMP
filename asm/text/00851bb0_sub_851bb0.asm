.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d2d0:byte
extern unk_c16f08:byte
public sub_851bb0
.text segment byte public use32 'CODE'
sub_851bb0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d2d0]
fstp dword ptr ds:[unk_c16f08]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
