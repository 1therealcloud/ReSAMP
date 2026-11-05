.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bb420c:byte
extern unk_bb4210:byte
public sub_84f960
.text segment byte public use32 'CODE'
sub_84f960:
fld dword ptr ds:[unk_bb420c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bb4210]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
