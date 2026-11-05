.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863868:byte
extern unk_b714fc:byte
public sub_84d990
.text segment byte public use32 'CODE'
sub_84d990:
fld dword ptr ds:[unk_863868]
fmul dword ptr ds:[unk_863868]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b714fc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
