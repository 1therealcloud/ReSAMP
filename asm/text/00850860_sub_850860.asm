.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86bf0c:byte
extern unk_c02dd0:byte
public sub_850860
.text segment byte public use32 'CODE'
sub_850860:
fld dword ptr ds:[unk_86bf0c]
fmul dword ptr ds:[unk_86bf0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c02dd0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
