.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863c4c:byte
extern unk_b744d4:byte
public sub_84e380
.text segment byte public use32 'CODE'
sub_84e380:
fld dword ptr ds:[unk_863c4c]
fmul dword ptr ds:[unk_863c4c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b744d4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
