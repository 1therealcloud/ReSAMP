.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aaac:byte
extern unk_a9af7c:byte
public sub_84b850
.text segment byte public use32 'CODE'
sub_84b850:
fld dword ptr ds:[unk_85aaac]
fmul dword ptr ds:[unk_85aaac]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9af7c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
