.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85f260:byte
extern unk_b61c30:byte
public sub_84c980
.text segment byte public use32 'CODE'
sub_84c980:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85f260]
fstp dword ptr ds:[unk_b61c30]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
