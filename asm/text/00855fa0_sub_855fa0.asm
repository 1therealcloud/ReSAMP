.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_874750:byte
extern unk_c92130:byte
public sub_855fa0
.text segment byte public use32 'CODE'
sub_855fa0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_874750]
fstp dword ptr ds:[unk_c92130]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
