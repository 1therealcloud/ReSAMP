.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8665b8:byte
extern unk_ba82f0:byte
public sub_84ef80
.text segment byte public use32 'CODE'
sub_84ef80:
fld dword ptr ds:[unk_8665b8]
fmul dword ptr ds:[unk_8665b8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_ba82f0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
