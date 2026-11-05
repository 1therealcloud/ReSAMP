.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f360:byte
extern unk_b61d60:byte
public sub_84cad0
.text segment byte public use32 'CODE'
sub_84cad0:
fld dword ptr ds:[unk_85f360]
fmul dword ptr ds:[unk_85f360]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b61d60]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
