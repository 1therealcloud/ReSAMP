.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859f48:byte
extern unk_a95784:byte
public sub_84ad60
.text segment byte public use32 'CODE'
sub_84ad60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859f48]
fstp dword ptr ds:[unk_a95784]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
