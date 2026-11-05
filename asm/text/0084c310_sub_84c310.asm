.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f08c:byte
extern unk_b6129c:byte
public sub_84c310
.text segment byte public use32 'CODE'
sub_84c310:
fld dword ptr ds:[unk_85f08c]
fmul dword ptr ds:[unk_85f08c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b6129c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
