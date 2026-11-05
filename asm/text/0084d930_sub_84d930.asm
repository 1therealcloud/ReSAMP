.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863860:byte
extern unk_b714f0:byte
public sub_84d930
.text segment byte public use32 'CODE'
sub_84d930:
fld dword ptr ds:[unk_863860]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b714f0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
