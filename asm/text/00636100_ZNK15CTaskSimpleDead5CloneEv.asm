.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleDead:byte
extern _eh_handler_636100:near
public _ZNK15CTaskSimpleDead5CloneEv
public loc_636165
.text segment byte public use32 'CODE'
_ZNK15CTaskSimpleDead5CloneEv:
push -1
push offset _eh_handler_636100
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 010h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_636165
push ebx
mov bl, byte ptr [edi + 0Ch]
mov edi, dword ptr [edi + 8]
shr bl, 1
mov ecx, esi
and bl, 1
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 0Ch]
and bl, 1
shl bl, 1
and al, 0F9h
or bl, al
or bl, 1
mov byte ptr [esi + 0Ch], bl
mov dword ptr [esi], offset _ZTV15CTaskSimpleDead
mov dword ptr [esi + 8], edi
mov eax, esi
pop ebx
loc_636165:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
