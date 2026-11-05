.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_874750:byte
extern unk_c92120:byte
public sub_855f20
.text segment byte public use32 'CODE'
sub_855f20:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_874750]
fstp dword ptr ds:[unk_c92120]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
