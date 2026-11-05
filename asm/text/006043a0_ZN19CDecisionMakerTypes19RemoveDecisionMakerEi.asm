.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN21CPedGroupIntelligence25SetGroupDecisionMakerTypeEi:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern g_decisionMakers:byte
extern unk_c098e0:byte
extern unk_c09950:byte
extern unk_c0aff0:byte
extern unk_c0b01c:byte
public _ZN19CDecisionMakerTypes19RemoveDecisionMakerEi
public loc_6043e0
public loc_604417
public loc_60441f
public loc_60443a
public loc_604441
public loc_60445c
public loc_604484
.text segment byte public use32 'CODE'
_ZN19CDecisionMakerTypes19RemoveDecisionMakerEi:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
mov al, byte ptr [ebx + unk_c0b01c]
test al, al
mov dword ptr [esp + 4], ecx
je near ptr loc_604484
mov al, byte ptr [ebx + g_decisionMakers]
test al, al
push esi
push edi
jne short loc_60443a
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [ebp + 8]
test esi, esi
je short loc_60441f
mov edi, esi
imul edi, edi, 07C4h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6043e0:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 07C4h
test cl, cl
js short loc_604417
mov eax, dword ptr [ebp]
add eax, edi
je short loc_604417
mov ecx, dword ptr [eax + 047Ch]
cmp dword ptr [ecx + 0B4h], ebx
jne short loc_604417
mov edx, dword ptr [eax + 059Ch]
movsx eax, byte ptr [edx + 032h]
push eax
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
loc_604417:
test esi, esi
jne short loc_6043e0
mov ecx, dword ptr [esp + 010h]
loc_60441f:
pop ebp
mov byte ptr [ebx + unk_c0b01c], 0
mov byte ptr [ebx + g_decisionMakers], 0
mov eax, dword ptr [ecx]
pop edi
dec eax
pop esi
mov dword ptr [ecx], eax
pop ebx
pop ecx
ret 4
loc_60443a:
xor edi, edi
mov esi, offset unk_c09950
loc_604441:
mov al, byte ptr [edi + unk_c098e0]
test al, al
je short loc_60445c
cmp ebx, dword ptr [esi + 0298h]
jne short loc_60445c
push -1
mov ecx, esi
call near ptr _ZN21CPedGroupIntelligence25SetGroupDecisionMakerTypeEi
loc_60445c:
add esi, 02D4h
inc edi
cmp esi, offset unk_c0aff0
jl short loc_604441
mov eax, dword ptr [esp + 0Ch]
mov byte ptr [ebx + unk_c0b01c], 0
mov byte ptr [ebx + g_decisionMakers], 0
mov ecx, dword ptr [eax]
dec ecx
pop edi
mov dword ptr [eax], ecx
pop esi
loc_604484:
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
