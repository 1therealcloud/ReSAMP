.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872c0c:byte
extern unk_c89684:byte
public sub_855b20
.text segment byte public use32 'CODE'
sub_855b20:
fld dword ptr ds:[unk_872c0c]
fmul dword ptr ds:[unk_872c0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c89684]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
