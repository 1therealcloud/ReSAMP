.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872300:byte
extern unk_c2b9a4:byte
public sub_8542f0
.text segment byte public use32 'CODE'
sub_8542f0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872300]
fstp dword ptr ds:[unk_c2b9a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
