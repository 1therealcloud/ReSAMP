.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872be4:byte
extern unk_c8919c:byte
public sub_855a60
.text segment byte public use32 'CODE'
sub_855a60:
fld dword ptr ds:[unk_872be4]
fmul dword ptr ds:[unk_872be4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c8919c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
