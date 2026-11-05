.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_868a58:byte
extern unk_bc4060:byte
public sub_850080
.text segment byte public use32 'CODE'
sub_850080:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_868a58]
fstp dword ptr ds:[unk_bc4060]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
