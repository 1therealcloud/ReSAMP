.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern dummy_648E90:near
public CTask_86EFD0__m18
public loc_64cc8f
public loc_64ccc7
public loc_64ccce
.text segment byte public use32 'CODE'
CTask_86EFD0__m18:
push ecx
cmp dword ptr [esp + 0Ch], 2
push esi
mov esi, ecx
jne short loc_64ccce
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_64cc8f
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_64cc8f:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64ccc7
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr dummy_648E90
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
push 03F800000h
push eax
mov eax, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [esp + 01Ch]
push eax
call dword ptr [edx + 070h]
loc_64ccc7:
mov al, 1
pop esi
pop ecx
ret 0Ch
loc_64ccce:
xor al, al
pop esi
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
