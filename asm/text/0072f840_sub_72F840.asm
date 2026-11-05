.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87b1c:byte
extern unk_c87b84:byte
extern unk_c87bcc:byte
extern unk_c87c18:byte
extern unk_c87c58:byte
public _sub_72F840
.text segment byte public use32 'CODE'
_sub_72F840:
mov eax, dword ptr ds:[unk_c87c58]
dec eax
mov dword ptr ds:[unk_c87c58], eax
mov eax, dword ptr [eax*4 + unk_c87c18]
mov dword ptr ds:[unk_c87b1c], eax
mov dword ptr ds:[unk_c87b84], eax
mov dword ptr ds:[unk_c87bcc], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
