.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f398:byte
extern unk_b62c7c:byte
public sub_84cbb0
.text segment byte public use32 'CODE'
sub_84cbb0:
fld dword ptr ds:[unk_85f398]
fmul dword ptr ds:[unk_85f398]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b62c7c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
