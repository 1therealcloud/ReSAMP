.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872948:byte
extern unk_c73c34:byte
public sub_854f10
.text segment byte public use32 'CODE'
sub_854f10:
fld dword ptr ds:[unk_872948]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c73c34]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
