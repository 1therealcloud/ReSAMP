.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a6c:byte
public _ZN5CFont8SetSlantEf
.text segment byte public use32 'CODE'
_ZN5CFont8SetSlantEf:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c71a6c], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
