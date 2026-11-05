.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863adc:byte
extern unk_b72c88:byte
public sub_84e030
.text segment byte public use32 'CODE'
sub_84e030:
fld dword ptr ds:[unk_863adc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b72c88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
