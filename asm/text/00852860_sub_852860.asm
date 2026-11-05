.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86fc78:byte
extern unk_c18db4:byte
public sub_852860
.text segment byte public use32 'CODE'
sub_852860:
mov eax, dword ptr ds:[unk_86fc78]
mov dword ptr ds:[unk_c18db4], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
