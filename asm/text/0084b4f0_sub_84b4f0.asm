.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85a5b4:byte
extern unk_a9adac:byte
public sub_84b4f0
.text segment byte public use32 'CODE'
sub_84b4f0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85a5b4]
fstp dword ptr ds:[unk_a9adac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
