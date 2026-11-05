.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85eec8:byte
extern unk_b5f88c:byte
public sub_84c140
.text segment byte public use32 'CODE'
sub_84c140:
fld dword ptr ds:[unk_85eec8]
fmul dword ptr ds:[unk_85eec8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b5f88c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
