.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863ad0:byte
extern unk_b7296c:byte
public sub_84dfb0
.text segment byte public use32 'CODE'
sub_84dfb0:
fld dword ptr ds:[unk_863ad0]
fmul dword ptr ds:[unk_863ad0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b7296c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
