.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZdlPv:near
extern sub_49ea70:near
public _ZN4Fx_c15DestroyEntityFxEP7CEntity
public loc_4a1291
public loc_4a12b9
public loc_4a12c1
.text segment byte public use32 'CODE'
_ZN4Fx_c15DestroyEntityFxEP7CEntity:
push ebx
lea ebx, [ecx + 044h]
push esi
mov esi, dword ptr [ebx]
test esi, esi
je short loc_4a12c1
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
loc_4a1291:
cmp dword ptr [esi + 0Ch], ebp
mov edi, dword ptr [esi + 4]
jne short loc_4a12b9
push esi
mov ecx, ebx
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
mov ecx, dword ptr [esi + 8]
call near ptr _ZN10FxSystem_c4KillEv
mov ecx, esi
call near ptr sub_49ea70
push esi
call near ptr _ZdlPv
add esp, 4
loc_4a12b9:
test edi, edi
mov esi, edi
jne short loc_4a1291
pop edi
pop ebp
loc_4a12c1:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
