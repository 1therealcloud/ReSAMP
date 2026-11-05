.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87251c:byte
extern unk_c3a1e8:byte
public sub_854510
.text segment byte public use32 'CODE'
sub_854510:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_87251c]
fstp dword ptr ds:[unk_c3a1e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
