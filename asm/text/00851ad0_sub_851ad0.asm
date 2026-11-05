.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d2c0:byte
extern unk_c15438:byte
public sub_851ad0
.text segment byte public use32 'CODE'
sub_851ad0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d2c0]
fstp dword ptr ds:[unk_c15438]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
