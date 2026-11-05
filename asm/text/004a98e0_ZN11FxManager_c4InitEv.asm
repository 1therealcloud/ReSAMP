.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixCreatev:near
extern _ZN14FxMemoryPool_c4InitEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern __vector_constructor:near
extern _eh_handler_4a98e0:near
extern constructor:near
extern dummy_4A18B0:near
extern j_nullsub_19_0:near
public _ZN11FxManager_c4InitEv
public loc_4a9920
public loc_4a9968
public loc_4a996a
public loc_4a9978
.text segment byte public use32 'CODE'
_ZN11FxManager_c4InitEv:
push -1
push offset _eh_handler_4a98e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
push edi
mov edi, ecx
lea ecx, [edi + 0ACh]
call near ptr _ZN14FxMemoryPool_c4InitEv
xor esi, esi
mov dword ptr [edi + 088h], esi
lea ebx, [edi + 08Ch]
mov ebp, 8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a9920:
call near ptr _Z14RwMatrixCreatev
mov dword ptr [ebx], eax
add ebx, 4
dec ebp
jne short loc_4a9920
push 0EA64h
call near ptr dummy_4A18B0
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, esi
mov dword ptr [esp + 01Ch], esi
je short loc_4a9968
push offset j_nullsub_19_0
push offset constructor
push 03E8h
lea ebx, [eax + 4]
push 03Ch
push ebx
mov dword ptr [eax], 03E8h
call near ptr __vector_constructor
jmp short loc_4a996a
loc_4a9968:
xor ebx, ebx
loc_4a996a:
mov dword ptr [edi + 018h], ebx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
lea ebx, [edi + 01Ch]
loc_4a9978:
mov eax, dword ptr [edi + 018h]
add eax, esi
push eax
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 03Ch
cmp esi, 0EA60h
jl short loc_4a9978
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
