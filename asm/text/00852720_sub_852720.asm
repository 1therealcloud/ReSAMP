.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f824:byte
extern unk_c18d18:byte
public sub_852720
.text segment byte public use32 'CODE'
sub_852720:
fld dword ptr ds:[unk_86f824]
fmul dword ptr ds:[unk_86f824]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18d18]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
