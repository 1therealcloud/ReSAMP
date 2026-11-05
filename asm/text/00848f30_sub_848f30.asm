.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8585c0:byte
extern unk_8e3ee4:byte
public sub_848f30
.text segment byte public use32 'CODE'
sub_848f30:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8585c0]
fstp dword ptr ds:[unk_8e3ee4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
