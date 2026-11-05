.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_87251c:byte
extern unk_c3a1f8:byte
public sub_854590
.text segment byte public use32 'CODE'
sub_854590:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_87251c]
fstp dword ptr ds:[unk_c3a1f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
