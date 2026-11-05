.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871638:byte
extern unk_c1c848:byte
public sub_853740
.text segment byte public use32 'CODE'
sub_853740:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871638]
fstp dword ptr ds:[unk_c1c848]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
