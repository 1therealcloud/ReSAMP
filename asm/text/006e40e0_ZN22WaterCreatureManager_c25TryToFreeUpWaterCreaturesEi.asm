.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern unk_c1f930:byte
extern unk_c1f93c:byte
public _ZN22WaterCreatureManager_c25TryToFreeUpWaterCreaturesEi
public loc_6e40f0
public loc_6e4135
public loc_6e414c
public loc_6e4152
.text segment byte public use32 'CODE'
_ZN22WaterCreatureManager_c25TryToFreeUpWaterCreaturesEi:
push ebx
push esi
mov esi, dword ptr [ecx + 01A0Ch]
push edi
xor edi, edi
test esi, esi
je short loc_6e4152
nop
loc_6e40f0:
mov eax, dword ptr [esi + 8]
test dword ptr [eax + 01Ch], 020000h
mov ebx, dword ptr [esi + 4]
je short loc_6e414c
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_6e414c
push esi
mov ecx, offset unk_c1f93c
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_c1f930
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 8]
add esp, 4
test ecx, ecx
je short loc_6e4135
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_6e4135:
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 8], 0
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
inc edi
cmp edi, eax
jge short loc_6e4152
loc_6e414c:
test ebx, ebx
mov esi, ebx
jne short loc_6e40f0
loc_6e4152:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
