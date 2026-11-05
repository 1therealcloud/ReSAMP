.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSimpleBuffer__getPosition:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN6List_c9RemoveAllEv:near
extern __vector_constructor:near
extern _eh_handler_4a9ae0:near
extern constructor:near
extern dummy_4A18B0:near
extern j_nullsub_19_0:near
public _sub_4A9AE0
public loc_4a9b02
public loc_4a9b13
public loc_4a9b6e
public loc_4a9b70
public loc_4a9b80
.text segment byte public use32 'CODE'
_sub_4A9AE0:
push -1
push offset _eh_handler_4a9ae0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je short loc_4a9b13
loc_4a9b02:
mov edi, dword ptr [eax + 4]
push eax
mov ecx, esi
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
test edi, edi
mov eax, edi
jne short loc_4a9b02
loc_4a9b13:
mov ecx, esi
call near ptr _ZN6List_c9RemoveAllEv
lea ecx, [esi + 0ACh]
call near ptr _CSimpleBuffer__getPosition
lea ebx, [esi + 01Ch]
mov ecx, ebx
call near ptr _ZN6List_c9RemoveAllEv
push 0EA64h
call near ptr dummy_4A18B0
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_4a9b6e
push offset j_nullsub_19_0
push offset constructor
push 03E8h
lea edi, [eax + 4]
push 03Ch
push edi
mov dword ptr [eax], 03E8h
call near ptr __vector_constructor
jmp short loc_4a9b70
loc_4a9b6e:
xor edi, edi
loc_4a9b70:
mov dword ptr [esi + 018h], edi
mov dword ptr [esp + 018h], 0FFFFFFFFh
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4a9b80:
mov eax, dword ptr [esi + 018h]
add eax, edi
push eax
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add edi, 03Ch
cmp edi, 0EA60h
jl short loc_4a9b80
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
