.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aaac:byte
extern unk_a9af74:byte
public sub_84b810
.text segment byte public use32 'CODE'
sub_84b810:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85aaac]
fstp dword ptr ds:[unk_a9af74]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
