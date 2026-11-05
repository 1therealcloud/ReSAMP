.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a70:byte
extern unk_c71a74:byte
public _ZN5CFont16SetSlantRefPointEff
.text segment byte public use32 'CODE'
_ZN5CFont16SetSlantRefPointEff:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[unk_c71a70], eax
mov dword ptr ds:[unk_c71a74], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
