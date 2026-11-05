.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863998:byte
extern unk_b71824:byte
public sub_84dc30
.text segment byte public use32 'CODE'
sub_84dc30:
fld dword ptr ds:[unk_863998]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b71824]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
