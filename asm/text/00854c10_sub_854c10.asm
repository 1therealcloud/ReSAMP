.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872834:byte
extern unk_c6aa90:byte
public sub_854c10
.text segment byte public use32 'CODE'
sub_854c10:
fld dword ptr ds:[unk_872834]
fmul dword ptr ds:[unk_872834]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c6aa90]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
