.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages13BriefMessagesE:byte
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern unk_c1a7f0:byte
extern unk_c1a7f8:byte
extern unk_c1a7fc:byte
extern unk_c1a800:byte
extern unk_c1a804:byte
extern unk_c1a808:byte
extern unk_c1a80c:byte
extern unk_c1a810:byte
extern unk_c1a814:byte
extern unk_c1a81c:byte
extern unk_c1a820:byte
extern unk_c1a970:byte
extern unk_c1a9a0:byte
public _ZN9CMessages7ProcessEv
public loc_69ee76
public loc_69ee90
public loc_69eebf
public loc_69eeda
public loc_69ef20
public loc_69ef4d
public loc_69efb3
.text segment byte public use32 'CODE'
_ZN9CMessages7ProcessEv:
push ecx
push ebx
push ebp
push esi
xor edx, edx
push edi
xor ebp, ebp
mov ebx, offset unk_c1a970
mov dword ptr [esp + 010h], 7
loc_69ee76:
cmp dword ptr [ebx], edx
je short loc_69eeda
mov eax, dword ptr [ebx + 8]
mov esi, dword ptr [ebx + 0Ch]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, esi
cmp ecx, eax
jbe short loc_69eeda
mov dword ptr [ebx], edx
mov edi, edi
loc_69ee90:
movsx eax, dx
add eax, ebp
lea eax, [eax + eax*2]
shl eax, 4
mov ecx, dword ptr [eax + unk_c1a9a0]
test ecx, ecx
lea esi, [eax + unk_c1a9a0]
je short loc_69eebf
inc edx
cmp dx, 3
lea edi, [eax + unk_c1a970]
mov ecx, 0Ch
rep movsd
jl short loc_69ee90
loc_69eebf:
movsx eax, dx
add eax, ebp
lea ecx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shl ecx, 4
xor edx, edx
mov dword ptr [ecx + unk_c1a970], edx
mov dword ptr [ebx + 0Ch], eax
loc_69eeda:
mov eax, dword ptr [esp + 010h]
add ebp, 4
add ebx, 0C0h
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_69ee76
cmp dword ptr ds:[unk_c1a7f0], edx
je near ptr loc_69efb3
mov ecx, dword ptr ds:[unk_c1a7fc]
mov eax, dword ptr ds:[unk_c1a7f8]
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ecx
cmp ebx, eax
jbe near ptr loc_69efb3
mov dword ptr ds:[unk_c1a7f0], edx
jmp short loc_69ef20
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69ef20:
movsx eax, dx
lea eax, [eax + eax*2]
shl eax, 4
mov ecx, dword ptr [eax + unk_c1a820]
test ecx, ecx
lea esi, [eax + unk_c1a820]
je short loc_69ef4d
inc edx
cmp dx, 7
lea edi, [eax + unk_c1a7f0]
mov ecx, 0Ch
rep movsd
jl short loc_69ef20
loc_69ef4d:
movsx eax, dx
lea ecx, [eax + eax*2]
shl ecx, 4
mov dword ptr [ecx + unk_c1a7f0], 0
mov eax, dword ptr ds:[unk_c1a7f0]
test eax, eax
mov dword ptr ds:[unk_c1a7fc], ebx
je short loc_69efb3
mov cl, byte ptr ds:[unk_c1a81c]
test cl, cl
je short loc_69efb3
mov edx, dword ptr ds:[_ZN9CMessages13BriefMessagesE]
mov ecx, dword ptr ds:[unk_c1a814]
push edx
mov edx, dword ptr ds:[unk_c1a810]
push ecx
mov ecx, dword ptr ds:[unk_c1a80c]
push edx
mov edx, dword ptr ds:[unk_c1a808]
push ecx
mov ecx, dword ptr ds:[unk_c1a804]
push edx
mov edx, dword ptr ds:[unk_c1a800]
push ecx
push edx
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_69efb3:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
