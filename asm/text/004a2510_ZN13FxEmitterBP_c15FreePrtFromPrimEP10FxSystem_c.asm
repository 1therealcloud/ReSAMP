.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern dummy_4A93B0:near
extern g_fxMan:byte
public _ZN13FxEmitterBP_c15FreePrtFromPrimEP10FxSystem_c
public loc_4a2520
public loc_4a252c
public loc_4a2532
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c15FreePrtFromPrimEP10FxSystem_c:
add ecx, 020h
push esi
mov esi, dword ptr [ecx]
test esi, esi
je short loc_4a252c
mov eax, dword ptr [esp + 8]
mov edi, edi
loc_4a2520:
cmp dword ptr [esi + 028h], eax
je short loc_4a2532
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_4a2520
loc_4a252c:
xor al, al
pop esi
ret 4
loc_4a2532:
push esi
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset g_fxMan
call near ptr dummy_4A93B0
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
