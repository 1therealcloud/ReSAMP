.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d74:byte
extern unk_baf664:byte
public sub_84f6e0
.text segment byte public use32 'CODE'
sub_84f6e0:
fld dword ptr ds:[unk_866d74]
fmul dword ptr ds:[unk_866d74]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_baf664]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
