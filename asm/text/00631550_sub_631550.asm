.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleSitDown__ctor:near
extern CTaskSimpleSitIdle__ctor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleStandUp:byte
extern _eh_handler_631550:near
public sub_631550
public loc_6315d4
public loc_631613
public loc_631663
public loc_63167b
public loc_631683
public loc_631685
.text segment byte public use32 'CODE'
sub_631550:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_631550
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
cmp ecx, 0DEh
jg near ptr loc_63167b
je near ptr loc_631613
sub ecx, 0DCh
je short loc_6315d4
dec ecx
jne near ptr loc_631685
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je near ptr loc_631683
mov edx, dword ptr [edi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [edi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleSitIdle__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6315d4:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_631683
xor ecx, ecx
mov cl, byte ptr [edi + 010h]
push ecx
mov ecx, eax
call near ptr CTaskSimpleSitDown__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_631613:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 014h], 2
je short loc_631663
mov bl, byte ptr [edi + 010h]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTaskSimpleStandUp
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], 0
mov dword ptr [esi + 0Ch], 0
mov eax, esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_631663:
xor esi, esi
mov eax, esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_63167b:
cmp ecx, 0516h
jne short loc_631685
loc_631683:
xor eax, eax
loc_631685:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
