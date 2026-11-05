.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern unk_c87b14:byte
extern unk_c87b18:byte
extern unk_c87b1c:byte
extern unk_c87b34:byte
extern unk_c87b84:byte
extern unk_c87bcc:byte
extern unk_c87c18:byte
extern unk_c87c58:byte
public _sub_72F8F0
public loc_72f990
public loc_72f9af
.text segment byte public use32 'CODE'
_sub_72F8F0:
mov eax, dword ptr ds:[unk_c87c58]
mov ecx, dword ptr ds:[unk_c87b1c]
mov dword ptr [eax*4 + unk_c87c18], ecx
mov eax, dword ptr ds:[unk_c87c58]
inc eax
mov dword ptr ds:[unk_c87c58], eax
push esi
mov dword ptr [eax*4 + unk_c87c18], 1
mov esi, dword ptr ds:[unk_c87c58]
push edi
mov edi, dword ptr [esp + 0Ch]
inc esi
mov dword ptr ds:[unk_c87c58], esi
or eax, 0FFFFFFFFh
lea esi, [edi*4]
push esi
mov dword ptr ds:[unk_c87b34], 0
mov dword ptr ds:[unk_c87b1c], eax
mov dword ptr ds:[unk_c87b84], eax
mov dword ptr ds:[unk_c87bcc], eax
call near ptr _malloc
push esi
mov dword ptr ds:[unk_c87b18], eax
call near ptr _malloc
mov dword ptr ds:[unk_c87b14], eax
mov eax, dword ptr ds:[unk_c87c58]
add esp, 8
dec eax
mov dword ptr ds:[unk_c87c58], eax
mov eax, dword ptr [eax*4 + unk_c87c18]
mov dword ptr ds:[unk_c87b1c], eax
mov dword ptr ds:[unk_c87b84], eax
mov dword ptr ds:[unk_c87bcc], eax
xor eax, eax
test edi, edi
jle short loc_72f9af
mov edi, edi
loc_72f990:
mov edx, dword ptr ds:[unk_c87b18]
mov dword ptr [edx + eax*4], 0
mov ecx, dword ptr ds:[unk_c87b14]
mov dword ptr [ecx + eax*4], 0
inc eax
cmp eax, edi
jl short loc_72f990
loc_72f9af:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
