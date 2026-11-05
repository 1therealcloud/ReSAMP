.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872b0c:byte
extern unk_c8870c:byte
public sub_8557a0
.text segment byte public use32 'CODE'
sub_8557a0:
fld dword ptr ds:[unk_872b0c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c8870c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
