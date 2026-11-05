.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c274:byte
extern unk_c092a4:byte
public sub_850db0
.text segment byte public use32 'CODE'
sub_850db0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c274]
fstp dword ptr ds:[unk_c092a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
