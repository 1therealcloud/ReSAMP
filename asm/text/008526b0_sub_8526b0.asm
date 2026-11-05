.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86f668:byte
extern unk_c18cf0:byte
public sub_8526b0
.text segment byte public use32 'CODE'
sub_8526b0:
mov eax, dword ptr ds:[unk_86f668]
mov dword ptr ds:[unk_c18cf0], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
