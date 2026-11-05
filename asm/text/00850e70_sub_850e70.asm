.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c3d8:byte
extern unk_c0983c:byte
public sub_850e70
.text segment byte public use32 'CODE'
sub_850e70:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c3d8]
fstp dword ptr ds:[unk_c0983c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
