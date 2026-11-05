.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859078:byte
extern unk_96919c:byte
public sub_849960
.text segment byte public use32 'CODE'
sub_849960:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859078]
fstp dword ptr ds:[unk_96919c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
