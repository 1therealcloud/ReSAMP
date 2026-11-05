.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858c44:byte
extern unk_969014:byte
public sub_8496c0
.text segment byte public use32 'CODE'
sub_8496c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858c44]
fstp dword ptr ds:[unk_969014]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
