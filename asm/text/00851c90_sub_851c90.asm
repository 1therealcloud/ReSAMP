.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2e0:byte
extern unk_c17028:byte
public sub_851c90
.text segment byte public use32 'CODE'
sub_851c90:
fld dword ptr ds:[unk_86d2e0]
fmul dword ptr ds:[unk_86d2e0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c17028]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
