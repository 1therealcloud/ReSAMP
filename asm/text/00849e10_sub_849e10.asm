.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859980:byte
extern unk_96c034:byte
public sub_849e10
.text segment byte public use32 'CODE'
sub_849e10:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859980]
fstp dword ptr ds:[unk_96c034]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
