.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZdlPv:near
extern g_fxMan:byte
extern sub_49ea70:near
public _ZN4Fx_c17ExitEntitySystemsEv
public loc_4a12e0
public loc_4a1310
.text segment byte public use32 'CODE'
_ZN4Fx_c17ExitEntitySystemsEv:
push ebx
lea ebx, [ecx + 044h]
push esi
mov esi, dword ptr [ebx]
test esi, esi
je short loc_4a1310
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4a12e0:
mov edi, dword ptr [esi + 4]
push esi
mov ecx, ebx
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
mov eax, dword ptr [esi + 8]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, esi
call near ptr sub_49ea70
push esi
call near ptr _ZdlPv
add esp, 4
test edi, edi
mov esi, edi
jne short loc_4a12e0
pop edi
loc_4a1310:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
