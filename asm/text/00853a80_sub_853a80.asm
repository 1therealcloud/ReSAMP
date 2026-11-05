.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8718fc:byte
extern unk_c1caf0:byte
public sub_853a80
.text segment byte public use32 'CODE'
sub_853a80:
fld dword ptr ds:[unk_8718fc]
fmul dword ptr ds:[unk_8718fc]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1caf0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
