.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86b968:byte
extern unk_c02ba4:byte
public sub_850660
.text segment byte public use32 'CODE'
sub_850660:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86b968]
fstp dword ptr ds:[unk_c02ba4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
