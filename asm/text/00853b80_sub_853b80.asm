.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_871ab8:byte
extern unk_c1cb14:byte
public sub_853b80
.text segment byte public use32 'CODE'
sub_853b80:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_871ab8]
fstp dword ptr ds:[unk_c1cb14]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
