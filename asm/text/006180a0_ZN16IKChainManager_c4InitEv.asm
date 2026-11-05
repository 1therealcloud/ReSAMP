.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public _ZN16IKChainManager_c4InitEv
public loc_6180b0
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c4InitEv:
push ebx
push esi
push edi
lea ebx, [ecx + 0B0Ch]
mov esi, ecx
mov edi, 020h
loc_6180b0:
push esi
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 058h
dec edi
jne short loc_6180b0
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
