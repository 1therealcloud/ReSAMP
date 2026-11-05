.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public _ZN17BoneNodeManager_c4InitEv
public loc_617400
.text segment byte public use32 'CODE'
_ZN17BoneNodeManager_c4InitEv:
push ebx
push esi
push edi
lea ebx, [ecx + 04C00h]
mov esi, ecx
mov edi, 080h
loc_617400:
push esi
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 098h
dec edi
jne short loc_617400
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
