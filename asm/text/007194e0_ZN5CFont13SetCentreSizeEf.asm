.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a8c:byte
public _ZN5CFont13SetCentreSizeEf
.text segment byte public use32 'CODE'
_ZN5CFont13SetCentreSizeEf:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c71a8c], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
