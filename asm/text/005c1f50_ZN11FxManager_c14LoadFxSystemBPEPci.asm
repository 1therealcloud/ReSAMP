.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8ReadLineiPci:near
extern _ZN12FxSystemBP_c4LoadEPcii:near
extern _ZN12FxSystemBP_cC2Ev:near
extern _ZN12FxSystemBP_cnwEj:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _eh_handler_5c1f50:near
extern aD:byte
extern sscanf:near
public _ZN11FxManager_c14LoadFxSystemBPEPci
public loc_5c1fbf
.text segment byte public use32 'CODE'
_ZN11FxManager_c14LoadFxSystemBPEPci:
push -1
push offset _eh_handler_5c1f50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0108h
push ebx
mov ebx, dword ptr [esp + 0120h]
push esi
push edi
push 0100h
lea eax, [esp + 018h]
push eax
push ebx
mov edi, ecx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 024h]
push offset aD
push edx
call near ptr sscanf
push 024h
call near ptr _ZN12FxSystemBP_cnwEj
add esp, 01Ch
mov dword ptr [esp + 010h], eax
xor esi, esi
cmp eax, esi
mov dword ptr [esp + 011Ch], esi
je short loc_5c1fbf
mov ecx, eax
call near ptr _ZN12FxSystemBP_cC2Ev
mov esi, eax
loc_5c1fbf:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0124h]
push eax
push ebx
push ecx
mov ecx, esi
mov dword ptr [esp + 0128h], 0FFFFFFFFh
call near ptr _ZN12FxSystemBP_c4LoadEPcii
push esi
mov ecx, edi
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, dword ptr [esp + 0114h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0114h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
