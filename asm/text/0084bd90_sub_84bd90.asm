.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85c5b8:byte
extern unk_b4e6c8:byte
public sub_84bd90
.text segment byte public use32 'CODE'
sub_84bd90:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85c5b8]
fstp dword ptr ds:[unk_b4e6c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
