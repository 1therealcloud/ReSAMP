.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8594f8:byte
extern unk_96a710:byte
public sub_849ae0
.text segment byte public use32 'CODE'
sub_849ae0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8594f8]
fstp dword ptr ds:[unk_96a710]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
