.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87267c:byte
extern unk_c40424:byte
public sub_854a00
.text segment byte public use32 'CODE'
sub_854a00:
fld dword ptr ds:[unk_87267c]
fmul dword ptr ds:[unk_87267c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c40424]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
