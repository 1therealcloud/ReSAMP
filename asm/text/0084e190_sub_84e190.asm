.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863b44:byte
extern unk_b7344c:byte
public sub_84e190
.text segment byte public use32 'CODE'
sub_84e190:
fld dword ptr ds:[unk_863b44]
fmul dword ptr ds:[unk_863b44]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b7344c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
