.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863918:byte
extern unk_b7180c:byte
public sub_84db70
.text segment byte public use32 'CODE'
sub_84db70:
fld dword ptr ds:[unk_863918]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b7180c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
