.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863284:byte
extern unk_b70160:byte
public sub_84d7a0
.text segment byte public use32 'CODE'
sub_84d7a0:
fld dword ptr ds:[unk_863284]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b70160]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
