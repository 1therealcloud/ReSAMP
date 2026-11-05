.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859d98:byte
extern unk_a95154:byte
public sub_84a840
.text segment byte public use32 'CODE'
sub_84a840:
fld dword ptr ds:[unk_859d98]
fmul dword ptr ds:[unk_859d98]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a95154]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
