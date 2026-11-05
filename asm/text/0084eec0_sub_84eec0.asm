.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_865594:byte
extern unk_ba82cc:byte
public sub_84eec0
.text segment byte public use32 'CODE'
sub_84eec0:
fld dword ptr ds:[unk_865594]
fmul dword ptr ds:[unk_865594]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_ba82cc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
