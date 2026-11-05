.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85f398:byte
extern unk_b62c84:byte
public sub_84cbf0
.text segment byte public use32 'CODE'
sub_84cbf0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85f398]
fstp dword ptr ds:[unk_b62c84]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
