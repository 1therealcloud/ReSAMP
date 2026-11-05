.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c1f4:byte
extern unk_c091cc:byte
public sub_850c40
.text segment byte public use32 'CODE'
sub_850c40:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c1f4]
fstp dword ptr ds:[unk_c091cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
