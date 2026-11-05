.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c091f4:byte
extern unk_c091f8:byte
extern unk_c091fc:byte
extern unk_c09204:byte
extern unk_c09208:byte
extern unk_c0920c:byte
extern unk_c09214:byte
extern unk_c09218:byte
extern unk_c0921c:byte
extern unk_c09234:byte
extern unk_c09238:byte
extern unk_c0923c:byte
extern unk_c09244:byte
extern unk_c09248:byte
extern unk_c0924c:byte
extern unk_c09254:byte
extern unk_c09258:byte
extern unk_c0925c:byte
extern unk_c09264:byte
extern unk_c09268:byte
extern unk_c0926c:byte
public _ZN6CGangs10InitialiseEv
.text segment byte public use32 'CODE'
_ZN6CGangs10InitialiseEv:
xor eax, eax
mov ecx, 016h
mov edx, 01Ch
mov dword ptr ds:[unk_c091f4], ecx
mov dword ptr ds:[unk_c091f8], edx
mov dword ptr ds:[unk_c091fc], eax
mov dword ptr ds:[unk_c09204], ecx
mov dword ptr ds:[unk_c09208], eax
mov dword ptr ds:[unk_c0920c], eax
mov dword ptr ds:[unk_c09214], ecx
mov dword ptr ds:[unk_c09218], eax
mov dword ptr ds:[unk_c0921c], eax
mov dword ptr ds:[unk_c09234], ecx
mov dword ptr ds:[unk_c09238], edx
mov dword ptr ds:[unk_c0923c], eax
mov dword ptr ds:[unk_c09244], 018h
mov dword ptr ds:[unk_c09248], eax
mov dword ptr ds:[unk_c0924c], eax
mov dword ptr ds:[unk_c09254], ecx
mov dword ptr ds:[unk_c09258], 01Eh
mov dword ptr ds:[unk_c0925c], eax
mov dword ptr ds:[unk_c09264], ecx
mov dword ptr ds:[unk_c09268], edx
mov dword ptr ds:[unk_c0926c], eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
