.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FurnitureGroup_c4InitEv:near
extern _ZN18FurnitureManager_c13LoadFurnitureEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern g_currFurnitureId:byte
extern g_currSubGroupId:byte
public _ZN18FurnitureManager_c4InitEv
public loc_5c04c2
public loc_5c04d7
.text segment byte public use32 'CODE'
_ZN18FurnitureManager_c4InitEv:
push ebx
push ebp
push esi
mov ebp, ecx
xor eax, eax
push edi
mov word ptr ds:[g_currSubGroupId], ax
mov word ptr ds:[g_currFurnitureId], ax
lea ebx, [ebp + 0206Ch]
lea esi, [ebp + 06Ch]
mov edi, 0200h
loc_5c04c2:
push esi
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 010h
dec edi
jne short loc_5c04c2
mov esi, ebp
mov edi, 9
loc_5c04d7:
mov ecx, esi
call near ptr _ZN16FurnitureGroup_c4InitEv
add esi, 0Ch
dec edi
jne short loc_5c04d7
mov ecx, ebp
call near ptr _ZN18FurnitureManager_c13LoadFurnitureEv
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
