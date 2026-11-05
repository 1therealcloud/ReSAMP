.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863298:byte
extern unk_b70188:byte
public sub_84d8c0
.text segment byte public use32 'CODE'
sub_84d8c0:
fld dword ptr ds:[unk_863298]
fmul dword ptr ds:[unk_863298]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b70188]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
