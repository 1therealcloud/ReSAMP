.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858c6c:byte
extern unk_969060:byte
public sub_8497e0
.text segment byte public use32 'CODE'
sub_8497e0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858c6c]
fstp dword ptr ds:[unk_969060]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
