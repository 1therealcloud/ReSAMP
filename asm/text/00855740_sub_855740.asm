.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b08:byte
extern unk_c88064:byte
public sub_855740
.text segment byte public use32 'CODE'
sub_855740:
fld dword ptr ds:[unk_872b08]
fmul dword ptr ds:[unk_872b08]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c88064]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
