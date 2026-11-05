.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859e7c:byte
extern unk_a9516c:byte
public sub_84a900
.text segment byte public use32 'CODE'
sub_84a900:
fld dword ptr ds:[unk_859e7c]
fmul dword ptr ds:[unk_859e7c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9516c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
