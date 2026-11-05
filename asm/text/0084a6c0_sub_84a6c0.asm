.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859cf4:byte
extern unk_a90840:byte
public sub_84a6c0
.text segment byte public use32 'CODE'
sub_84a6c0:
fld dword ptr ds:[unk_859cf4]
fmul dword ptr ds:[unk_859cf4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a90840]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
