.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleFall__ctor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleGetUp:byte
extern _eh_handler_678900:near
public sub_678900
public loc_678936
public loc_678938
public loc_67894b
public loc_678987
.text segment byte public use32 'CODE'
sub_678900:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_678900
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
xor ebx, ebx
xor eax, eax
sub ecx, 0CDh
je short loc_678987
sub ecx, 2
je short loc_67894b
sub ecx, 0447h
jne short loc_678938
loc_678936:
xor eax, eax
loc_678938:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_67894b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 010h], ebx
je short loc_678936
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleFall__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_678987:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
cmp esi, ebx
mov dword ptr [esp + 010h], 1
je short loc_678936
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 8]
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi], offset __vt__CTaskSimpleGetUp
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
