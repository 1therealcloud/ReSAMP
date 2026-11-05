.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f28:byte
extern unk_a951e8:byte
public sub_84acc0
.text segment byte public use32 'CODE'
sub_84acc0:
fld dword ptr ds:[unk_859f28]
fmul dword ptr ds:[unk_859f28]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a951e8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
