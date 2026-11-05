.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872940:byte
extern unk_c71be8:byte
public sub_854e80
.text segment byte public use32 'CODE'
sub_854e80:
fld dword ptr ds:[unk_872940]
fmul dword ptr ds:[unk_872940]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c71be8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
