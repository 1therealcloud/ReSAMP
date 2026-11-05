.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872994:byte
extern unk_c79a94:byte
public sub_8551d0
.text segment byte public use32 'CODE'
sub_8551d0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872994]
fstp dword ptr ds:[unk_c79a94]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
