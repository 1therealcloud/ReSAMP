.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c1f8:byte
extern unk_c091c8:byte
public sub_850c20
.text segment byte public use32 'CODE'
sub_850c20:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c1f8]
fstp dword ptr ds:[unk_c091c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
