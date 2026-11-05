.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c11GetNumItemsEv:near
extern dummy_4A93B0:near
extern g_fxMan:byte
extern sub_4a21d0:near
public _ZN13FxEmitterBP_c6UpdateEf
public loc_4a2bdd
public loc_4a2be6
public loc_4a2bf3
public loc_4a2c27
public loc_4a2c2a
public loc_4a2c33
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c6UpdateEf:
push ecx
push ebx
mov ebx, ecx
push ebp
lea ebp, [ebx + 020h]
mov ecx, ebp
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
mov dword ptr [esp + 8], eax
jne short loc_4a2bdd
pop ebp
pop ebx
pop ecx
ret 4
loc_4a2bdd:
push esi
mov esi, dword ptr [ebp]
test esi, esi
je short loc_4a2c33
push edi
loc_4a2be6:
mov eax, dword ptr [esi + 028h]
cmp byte ptr [eax + 051h], 3
jne short loc_4a2bf3
mov byte ptr [eax + 051h], 2
loc_4a2bf3:
mov eax, dword ptr [esi + 028h]
cmp byte ptr [eax + 050h], 2
je short loc_4a2c27
mov ecx, dword ptr [esp + 018h]
push esi
push ecx
mov ecx, ebx
call near ptr sub_4a21d0
test al, al
je short loc_4a2c27
mov edi, dword ptr [esi + 4]
push esi
mov ecx, ebp
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset g_fxMan
call near ptr dummy_4A93B0
mov esi, edi
jmp short loc_4a2c2a
loc_4a2c27:
mov esi, dword ptr [esi + 4]
loc_4a2c2a:
test esi, esi
jne short loc_4a2be6
mov eax, dword ptr [esp + 010h]
pop edi
loc_4a2c33:
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
