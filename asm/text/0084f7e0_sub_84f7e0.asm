.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bb3dd8:byte
extern unk_bb3ddc:byte
public sub_84f7e0
.text segment byte public use32 'CODE'
sub_84f7e0:
fld dword ptr ds:[unk_bb3dd8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bb3ddc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
