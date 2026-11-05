.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b6baec:byte
extern unk_b6baf0:byte
public sub_84d3d0
.text segment byte public use32 'CODE'
sub_84d3d0:
fld dword ptr ds:[unk_b6baec]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b6baf0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
