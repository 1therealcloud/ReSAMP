.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859c14:byte
extern unk_a430a0:byte
public sub_84a4c0
.text segment byte public use32 'CODE'
sub_84a4c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859c14]
fstp dword ptr ds:[unk_a430a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
