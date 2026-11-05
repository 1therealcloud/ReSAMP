.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8729b8:byte
extern unk_c7c740:byte
public sub_8552f0
.text segment byte public use32 'CODE'
sub_8552f0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8729b8]
fstp dword ptr ds:[unk_c7c740]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
