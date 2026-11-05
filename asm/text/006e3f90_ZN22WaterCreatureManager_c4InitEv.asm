.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public _ZN22WaterCreatureManager_c4InitEv
public loc_6e3fa3
.text segment byte public use32 'CODE'
_ZN22WaterCreatureManager_c4InitEv:
push ebx
push ebp
push esi
mov ebp, ecx
push edi
lea ebx, [ebp + 01A00h]
mov esi, ebp
mov edi, 080h
loc_6e3fa3:
push esi
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 034h
dec edi
jne short loc_6e3fa3
pop edi
pop esi
mov dword ptr [ebp + 01A18h], 0
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
