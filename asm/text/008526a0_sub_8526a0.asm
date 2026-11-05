.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86f648:byte
extern unk_c18cec:byte
public sub_8526a0
.text segment byte public use32 'CODE'
sub_8526a0:
mov eax, dword ptr ds:[unk_86f648]
mov dword ptr ds:[unk_c18cec], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
