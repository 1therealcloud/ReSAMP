.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85896c:byte
extern unk_8e3fc4:byte
public sub_849030
.text segment byte public use32 'CODE'
sub_849030:
fld dword ptr ds:[unk_85896c]
fmul dword ptr ds:[unk_85896c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_8e3fc4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
