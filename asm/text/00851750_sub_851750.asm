.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86d050:byte
extern unk_c0bc04:byte
public sub_851750
.text segment byte public use32 'CODE'
sub_851750:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86d050]
fstp dword ptr ds:[unk_c0bc04]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
