.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c87adc:byte
extern unk_c87ae0:byte
public sub_8555f0
.text segment byte public use32 'CODE'
sub_8555f0:
fld dword ptr ds:[unk_c87adc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c87ae0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
