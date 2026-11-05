.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866d78:byte
extern unk_bb3dcc:byte
public sub_84f760
.text segment byte public use32 'CODE'
sub_84f760:
fld dword ptr ds:[unk_866d78]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb3dcc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
