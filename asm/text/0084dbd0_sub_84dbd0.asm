.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863920:byte
extern unk_b71818:byte
public sub_84dbd0
.text segment byte public use32 'CODE'
sub_84dbd0:
fld dword ptr ds:[unk_863920]
fmul dword ptr ds:[unk_863920]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b71818]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
