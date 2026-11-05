.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859818:byte
extern unk_96a8c4:byte
public sub_849c60
.text segment byte public use32 'CODE'
sub_849c60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859818]
fstp dword ptr ds:[unk_96a8c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
