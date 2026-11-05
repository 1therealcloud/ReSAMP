.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern sub_617870:near
public sub_618170
.text segment byte public use32 'CODE'
sub_618170:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, edi
call near ptr sub_617870
push edi
lea ecx, [esi + 0B00h]
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push edi
lea ecx, [esi + 0B0Ch]
call near ptr _ZN6List_c7AddItemEP10ListItem_c
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
