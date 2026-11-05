.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b64:byte
extern unk_c888c4:byte
public sub_855980
.text segment byte public use32 'CODE'
sub_855980:
fld dword ptr ds:[unk_872b64]
fmul dword ptr ds:[unk_872b64]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c888c4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
