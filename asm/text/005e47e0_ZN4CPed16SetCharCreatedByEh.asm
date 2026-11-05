.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedIntelligence__setMeleeAccuracyA:near
extern CPedIntelligence__setMeleeAccuracyB:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern unk_86c92c:byte
public _ZN4CPed16SetCharCreatedByEh
public loc_5e47fc
public loc_5e4800
public loc_5e4812
public loc_5e4814
public loc_5e4874
.text segment byte public use32 'CODE'
_ZN4CPed16SetCharCreatedByEh:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0598h]
test eax, eax
mov cl, byte ptr [esp + 8]
mov byte ptr [esi + 0484h], cl
je short loc_5e47fc
cmp eax, 1
jne short loc_5e4800
loc_5e47fc:
push -2
jmp short loc_5e4814
loc_5e4800:
cmp cl, 2
je short loc_5e4812
mov eax, dword ptr [esi + 059Ch]
movsx ecx, byte ptr [eax + 032h]
push ecx
jmp short loc_5e4814
loc_5e4812:
push -1
loc_5e4814:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
cmp byte ptr [esi + 0484h], 2
jne short loc_5e4874
mov edx, dword ptr ds:[unk_86c92c]
mov ecx, dword ptr [esi + 047Ch]
push edx
call near ptr CPedIntelligence__setMeleeAccuracyB
mov eax, dword ptr ds:[unk_86c92c]
mov ecx, dword ptr [esi + 047Ch]
push eax
call near ptr CPedIntelligence__setMeleeAccuracyA
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e4874
cmp eax, 1
je short loc_5e4874
mov esi, dword ptr [esi + 047Ch]
mov dword ptr [esi + 0C8h], 0
mov dword ptr [esi + 0C4h], 0
loc_5e4874:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
