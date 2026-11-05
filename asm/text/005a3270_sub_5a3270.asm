.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern unk_bbc8b8:byte
public sub_5a3270
public loc_5a3280
public loc_5a32b7
public loc_5a32c5
.text segment byte public use32 'CODE'
sub_5a3270:
push ebx
lea ebx, [ecx + 03Ch]
push esi
mov esi, dword ptr [ebx]
test esi, esi
je short loc_5a32c5
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5a3280:
mov edi, dword ptr [esi + 4]
push esi
mov ecx, ebx
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_bbc8b8
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 8]
add esp, 4
test ecx, ecx
je short loc_5a32b7
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5a32b7:
test edi, edi
mov dword ptr [esi + 8], 0
mov esi, edi
jne short loc_5a3280
pop edi
loc_5a32c5:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
