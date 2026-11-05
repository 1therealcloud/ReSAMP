.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859a84:byte
extern unk_96f03c:byte
public sub_849fc0
.text segment byte public use32 'CODE'
sub_849fc0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859a84]
fstp dword ptr ds:[unk_96f03c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
