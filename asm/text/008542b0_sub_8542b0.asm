.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872300:byte
extern unk_c2b99c:byte
public sub_8542b0
.text segment byte public use32 'CODE'
sub_8542b0:
fld dword ptr ds:[unk_872300]
fmul dword ptr ds:[unk_872300]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c2b99c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
