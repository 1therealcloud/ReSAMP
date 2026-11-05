.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8638b8:byte
extern unk_b717f8:byte
public sub_84db10
.text segment byte public use32 'CODE'
sub_84db10:
fld dword ptr ds:[unk_8638b8]
fmul dword ptr ds:[unk_8638b8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b717f8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
