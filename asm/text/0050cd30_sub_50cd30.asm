.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
public sub_50cd30
public loc_50cd70
.text segment byte public use32 'CODE'
sub_50cd30:
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
mov esi, ecx
mov dword ptr [esi + 0C48h], 0
je short loc_50cd70
mov ecx, dword ptr [eax + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
test eax, eax
je short loc_50cd70
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_50cd70
mov ecx, dword ptr [esi + 0C48h]
mov dword ptr [esi + ecx*4 + 0C4Ch], eax
inc dword ptr [esi + 0C48h]
loc_50cd70:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
