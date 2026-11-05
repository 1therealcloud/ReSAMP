.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87251c:byte
extern unk_c3a1f0:byte
public sub_854550
.text segment byte public use32 'CODE'
sub_854550:
fld dword ptr ds:[unk_87251c]
fmul dword ptr ds:[unk_87251c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c3a1f0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
