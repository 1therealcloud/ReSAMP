.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f430:byte
extern unk_c18ca8:byte
public sub_8524a0
.text segment byte public use32 'CODE'
sub_8524a0:
fld dword ptr ds:[unk_86f430]
fmul dword ptr ds:[unk_86f430]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18ca8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
