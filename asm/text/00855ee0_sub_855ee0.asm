.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872eac:byte
extern unk_c8cddc:byte
public sub_855ee0
.text segment byte public use32 'CODE'
sub_855ee0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872eac]
fstp dword ptr ds:[unk_c8cddc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
