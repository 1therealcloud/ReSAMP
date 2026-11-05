.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863a38:byte
extern unk_b71f74:byte
public sub_84de10
.text segment byte public use32 'CODE'
sub_84de10:
fld dword ptr ds:[unk_863a38]
fmul dword ptr ds:[unk_863a38]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b71f74]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
