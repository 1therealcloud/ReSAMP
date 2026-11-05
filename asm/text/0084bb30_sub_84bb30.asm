.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85b894:byte
extern unk_a9b0ac:byte
public sub_84bb30
.text segment byte public use32 'CODE'
sub_84bb30:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85b894]
fstp dword ptr ds:[unk_a9b0ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
