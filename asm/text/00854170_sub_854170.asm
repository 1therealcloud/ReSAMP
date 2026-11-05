.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8722e4:byte
extern unk_c2b964:byte
public sub_854170
.text segment byte public use32 'CODE'
sub_854170:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8722e4]
fstp dword ptr ds:[unk_c2b964]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
