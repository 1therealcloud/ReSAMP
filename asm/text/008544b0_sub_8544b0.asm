.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872360:byte
extern unk_c38060:byte
public sub_8544b0
.text segment byte public use32 'CODE'
sub_8544b0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872360]
fstp dword ptr ds:[unk_c38060]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
