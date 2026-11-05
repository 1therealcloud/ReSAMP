.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_862e08:byte
extern unk_b6bae0:byte
public sub_84d350
.text segment byte public use32 'CODE'
sub_84d350:
fld dword ptr ds:[unk_862e08]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b6bae0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
