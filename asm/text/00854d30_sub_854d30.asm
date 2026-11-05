.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_87288c:byte
extern unk_c6e9a4:byte
public sub_854d30
.text segment byte public use32 'CODE'
sub_854d30:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_87288c]
fstp dword ptr ds:[unk_c6e9a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
