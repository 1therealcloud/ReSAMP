.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c85c:byte
extern unk_c0afd8:byte
public sub_851400
.text segment byte public use32 'CODE'
sub_851400:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c85c]
fstp dword ptr ds:[unk_c0afd8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
