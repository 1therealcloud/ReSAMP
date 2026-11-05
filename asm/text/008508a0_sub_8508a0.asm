.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86bf0c:byte
extern unk_c02dd8:byte
public sub_8508a0
.text segment byte public use32 'CODE'
sub_8508a0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86bf0c]
fstp dword ptr ds:[unk_c02dd8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
