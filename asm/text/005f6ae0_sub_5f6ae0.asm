.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_c09928:byte
extern unk_c0992c:byte
extern unk_c09948:byte
public sub_5f6ae0
public loc_5f6b10
public loc_5f6b1e
public loc_5f6b38
.text segment byte public use32 'CODE'
sub_5f6ae0:
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 010h]
lea ebx, [esi + eax*4 + 4]
push ebx
mov ecx, edi
mov dword ptr [ebx], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
cmp esi, offset unk_c09928
je short loc_5f6b1e
test edi, edi
je short loc_5f6b1e
mov eax, offset unk_c0992c
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f6b10:
cmp dword ptr [eax], edi
je short loc_5f6b1e
add eax, 4
cmp eax, offset unk_c09948
jl short loc_5f6b10
loc_5f6b1e:
mov ecx, dword ptr [ebx]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_5f6b38
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [ecx + 047Ch]
push 0
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
loc_5f6b38:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h
.text ends
end
