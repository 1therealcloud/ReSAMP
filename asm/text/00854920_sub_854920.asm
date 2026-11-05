.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87266c:byte
extern unk_c40344:byte
public sub_854920
.text segment byte public use32 'CODE'
sub_854920:
fld dword ptr ds:[unk_87266c]
fmul dword ptr ds:[unk_87266c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c40344]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
