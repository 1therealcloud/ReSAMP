.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872aa0:byte
extern unk_c87adc:byte
public sub_8555d0
.text segment byte public use32 'CODE'
sub_8555d0:
fld dword ptr ds:[unk_872aa0]
fmul dword ptr ds:[unk_872aa0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c87adc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
