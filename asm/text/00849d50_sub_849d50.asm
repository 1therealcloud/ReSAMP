.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8598a4:byte
extern unk_96abac:byte
public sub_849d50
.text segment byte public use32 'CODE'
sub_849d50:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8598a4]
fstp dword ptr ds:[unk_96abac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
