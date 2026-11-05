.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8638b8:byte
extern unk_b71800:byte
public sub_84db50
.text segment byte public use32 'CODE'
sub_84db50:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8638b8]
fstp dword ptr ds:[unk_b71800]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
