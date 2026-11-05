.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN6List_c9RemoveAllEv:near
public sub_617430
public loc_617447
.text segment byte public use32 'CODE'
sub_617430:
push ebx
push esi
mov esi, ecx
push edi
lea edi, [esi + 04C00h]
mov ecx, edi
call near ptr _ZN6List_c9RemoveAllEv
mov ebx, 080h
loc_617447:
push esi
mov ecx, edi
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 098h
dec ebx
jne short loc_617447
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
