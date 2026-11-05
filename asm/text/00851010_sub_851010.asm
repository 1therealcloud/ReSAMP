.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c64c:byte
extern unk_c09890:byte
public sub_851010
.text segment byte public use32 'CODE'
sub_851010:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c64c]
fstp dword ptr ds:[unk_c09890]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
