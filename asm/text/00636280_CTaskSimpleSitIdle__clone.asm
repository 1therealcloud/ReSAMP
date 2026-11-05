.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleSitIdle:byte
extern _eh_handler_636280:near
public CTaskSimpleSitIdle__clone
public loc_6362fb
.text segment byte public use32 'CODE'
CTaskSimpleSitIdle__clone:
push -1
push offset _eh_handler_636280
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_6362fb
mov al, byte ptr [edi + 8]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
mov byte ptr [esp + 0Ch], al
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi], offset __vt__CTaskSimpleSitIdle
mov byte ptr [esi + 8], cl
pop edi
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 01Ch], bl
mov byte ptr [esi + 01Dh], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret
loc_6362fb:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h
.text ends
end
