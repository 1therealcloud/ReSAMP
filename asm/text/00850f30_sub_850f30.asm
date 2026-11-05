.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c3e4:byte
extern unk_c09858:byte
public sub_850f30
.text segment byte public use32 'CODE'
sub_850f30:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c3e4]
fstp dword ptr ds:[unk_c09858]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
