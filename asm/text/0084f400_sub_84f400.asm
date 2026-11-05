.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_baf604:byte
extern unk_baf608:byte
public sub_84f400
.text segment byte public use32 'CODE'
sub_84f400:
fld dword ptr ds:[unk_baf604]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_baf608]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
