.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c44:byte
extern unk_96900c:byte
public sub_849680
.text segment byte public use32 'CODE'
sub_849680:
fld dword ptr ds:[unk_858c44]
fmul dword ptr ds:[unk_858c44]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96900c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
