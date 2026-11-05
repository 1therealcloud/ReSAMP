.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8722e0:byte
extern unk_c2b958:byte
public sub_854110
.text segment byte public use32 'CODE'
sub_854110:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8722e0]
fstp dword ptr ds:[unk_c2b958]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
