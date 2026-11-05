.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_867188:byte
extern unk_bc1c6c:byte
public sub_84fed0
.text segment byte public use32 'CODE'
sub_84fed0:
fld dword ptr ds:[unk_867188]
fmul dword ptr ds:[unk_867188]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bc1c6c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
