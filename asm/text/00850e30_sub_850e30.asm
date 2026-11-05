.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c3d8:byte
extern unk_c09834:byte
public sub_850e30
.text segment byte public use32 'CODE'
sub_850e30:
fld dword ptr ds:[unk_86c3d8]
fmul dword ptr ds:[unk_86c3d8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c09834]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
