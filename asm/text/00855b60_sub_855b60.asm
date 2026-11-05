.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872c0c:byte
extern unk_c8968c:byte
public sub_855b60
.text segment byte public use32 'CODE'
sub_855b60:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872c0c]
fstp dword ptr ds:[unk_c8968c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
