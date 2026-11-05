.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872940:byte
extern unk_c71bf0:byte
public sub_854ec0
.text segment byte public use32 'CODE'
sub_854ec0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872940]
fstp dword ptr ds:[unk_c71bf0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
