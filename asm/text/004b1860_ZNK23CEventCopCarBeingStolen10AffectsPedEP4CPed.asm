.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public _ZNK23CEventCopCarBeingStolen10AffectsPedEP4CPed
public loc_4b18b3
public loc_4b18ba
.text segment byte public use32 'CODE'
_ZNK23CEventCopCarBeingStolen10AffectsPedEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
je short loc_4b18ba
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_4b18ba
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b18ba
mov edi, dword ptr [esp + 0Ch]
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b18ba
cmp dword ptr [edi + 0598h], 6
jne short loc_4b18ba
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 058Ch]
jne short loc_4b18b3
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_4b18b3
pop edi
mov eax, 1
pop esi
ret 4
loc_4b18b3:
pop edi
xor eax, eax
pop esi
ret 4
loc_4b18ba:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
