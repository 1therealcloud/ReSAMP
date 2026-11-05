.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_a90840:byte
extern unk_a90844:byte
public sub_84a6e0
.text segment byte public use32 'CODE'
sub_84a6e0:
fld dword ptr ds:[unk_a90840]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_a90844]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
