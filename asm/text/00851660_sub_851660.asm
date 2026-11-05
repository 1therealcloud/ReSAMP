.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86cf10:byte
extern unk_c0b1e4:byte
public sub_851660
.text segment byte public use32 'CODE'
sub_851660:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86cf10]
fstp dword ptr ds:[unk_c0b1e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
