.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17850:byte
extern unk_c1785c:byte
public _sub_53BB10
.text segment byte public use32 'CODE'
_sub_53BB10:
xor eax, eax
mov dword ptr ds:[unk_c1785c], eax
mov dword ptr ds:[unk_c17850], eax
ret
db 090h,090h,090h
.text ends
end
