.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8594a8:byte
extern unk_969a38:byte
public sub_849a80
.text segment byte public use32 'CODE'
sub_849a80:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8594a8]
fstp dword ptr ds:[unk_969a38]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
