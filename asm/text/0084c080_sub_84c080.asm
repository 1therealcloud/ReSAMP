.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85eeac:byte
extern unk_b5f86c:byte
public sub_84c080
.text segment byte public use32 'CODE'
sub_84c080:
fld dword ptr ds:[unk_85eeac]
fmul dword ptr ds:[unk_85eeac]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b5f86c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
