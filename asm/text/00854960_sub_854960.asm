.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_87266c:byte
extern unk_c4034c:byte
public sub_854960
.text segment byte public use32 'CODE'
sub_854960:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_87266c]
fstp dword ptr ds:[unk_c4034c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
