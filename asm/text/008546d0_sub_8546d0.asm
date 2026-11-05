.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8725b0:byte
extern unk_c3efb4:byte
public sub_8546d0
.text segment byte public use32 'CODE'
sub_8546d0:
fld dword ptr ds:[unk_8725b0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c3efb4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
