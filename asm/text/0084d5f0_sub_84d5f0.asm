.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_862e6c:byte
extern unk_b6eba0:byte
public sub_84d5f0
.text segment byte public use32 'CODE'
sub_84d5f0:
fld dword ptr ds:[unk_862e6c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b6eba0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
