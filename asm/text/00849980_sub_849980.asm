.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85907c:byte
extern unk_9691a0:byte
public sub_849980
.text segment byte public use32 'CODE'
sub_849980:
fld dword ptr ds:[unk_85907c]
fmul dword ptr ds:[unk_85907c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_9691a0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
