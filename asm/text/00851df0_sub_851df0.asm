.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d484:byte
extern unk_c170a8:byte
public sub_851df0
.text segment byte public use32 'CODE'
sub_851df0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d484]
fstp dword ptr ds:[unk_c170a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
