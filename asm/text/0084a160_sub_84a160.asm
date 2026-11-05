.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859ae0:byte
extern unk_977bcc:byte
public sub_84a160
.text segment byte public use32 'CODE'
sub_84a160:
fld dword ptr ds:[unk_859ae0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_977bcc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
