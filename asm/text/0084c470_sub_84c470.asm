.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85f0b4:byte
extern unk_b612c8:byte
public sub_84c470
.text segment byte public use32 'CODE'
sub_84c470:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85f0b4]
fstp dword ptr ds:[unk_b612c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
