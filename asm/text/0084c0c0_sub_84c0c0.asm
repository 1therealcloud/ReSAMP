.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85eeac:byte
extern unk_b5f874:byte
public sub_84c0c0
.text segment byte public use32 'CODE'
sub_84c0c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85eeac]
fstp dword ptr ds:[unk_b5f874]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
