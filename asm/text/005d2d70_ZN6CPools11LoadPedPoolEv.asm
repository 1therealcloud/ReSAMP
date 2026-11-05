.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPedC2Eib:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN4CPednwEji:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _eh_handler_5d2d70:near
public _ZN6CPools11LoadPedPoolEv
public loc_5d2db0
public loc_5d2e0e
public loc_5d2e10
public loc_5d2e26
public loc_5d2e43
.text segment byte public use32 'CODE'
_ZN6CPools11LoadPedPoolEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5d2d70
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
push edi
lea eax, [esp + 8]
push 4
push eax
xor edi, edi
xor esi, esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 010h]
add esp, 8
test eax, eax
jle near ptr loc_5d2e43
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d2db0:
lea ecx, [esp + 010h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 01Ch]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea eax, [esp + 01Ch]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 024h]
add esp, 018h
test eax, eax
jne short loc_5d2e26
mov ecx, dword ptr [esp + 010h]
push ecx
push 07A4h
call near ptr _ZN4CPednwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_5d2e0e
push 0
push 0
mov ecx, eax
call near ptr _ZN10CPlayerPedC2Eib
jmp short loc_5d2e10
loc_5d2e0e:
xor eax, eax
loc_5d2e10:
mov byte ptr [eax + 071Ah], 064h
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov esi, eax
mov dword ptr ds:[_ZN6CWorld7PlayersE], eax
loc_5d2e26:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 064h]
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esp + 0Ch]
add esp, 4
inc edi
cmp edi, eax
jl near ptr loc_5d2db0
loc_5d2e43:
mov ecx, dword ptr [esp + 01Ch]
pop edi
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
