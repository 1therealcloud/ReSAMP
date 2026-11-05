.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_87298c:byte
extern unk_c799c4:byte
public sub_855170
.text segment byte public use32 'CODE'
sub_855170:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_87298c]
fstp dword ptr ds:[unk_c799c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
