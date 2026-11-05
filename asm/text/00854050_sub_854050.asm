.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872180:byte
extern unk_c279c0:byte
public sub_854050
.text segment byte public use32 'CODE'
sub_854050:
fld dword ptr ds:[unk_872180]
fmul dword ptr ds:[unk_872180]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c279c0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
