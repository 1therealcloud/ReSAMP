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
public _sub_72F810
.text segment byte public use32 'CODE'
_sub_72F810:
mov eax, dword ptr ds:[unk_c87c58]
mov ecx, dword ptr ds:[unk_c87b1c]
mov dword ptr [eax*4 + unk_c87c18], ecx
inc dword ptr ds:[unk_c87c58]
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c87b1c], eax
mov dword ptr ds:[unk_c87b84], eax
mov dword ptr ds:[unk_c87bcc], eax
ret
db 090h,090h,090h,090h
.text ends
end
