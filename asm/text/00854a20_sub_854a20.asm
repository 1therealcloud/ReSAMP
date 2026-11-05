.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c40424:byte
extern unk_c40428:byte
public sub_854a20
.text segment byte public use32 'CODE'
sub_854a20:
fld dword ptr ds:[unk_c40424]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c40428]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
