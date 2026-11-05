.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RxHeapAlloc:near
extern unk_c9a6b0:byte
public _RxClusterLockWrite
public loc_80552c
public loc_8055b1
public loc_8055bb
.text segment byte public use32 'CODE'
_RxClusterLockWrite:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 8]
mov eax, dword ptr [eax + edx*4]
cmp eax, -1
je near ptr loc_8055bb
lea edx, [eax*8]
push ebx
sub edx, eax
lea ebx, [ecx + edx*4 + 014h]
mov edx, dword ptr [ecx + edx*4 + 028h]
test edx, edx
jne short loc_80552c
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebx + 014h], eax
mov edx, dword ptr [eax + 4]
mov dword ptr [ebx + 018h], edx
loc_80552c:
or byte ptr [ebx], 8
mov ax, word ptr [ebx]
mov cl, al
and cl, 6
cmp cl, 2
jne short loc_8055b1
push ebp
mov bp, word ptr [ebx + 2]
and eax, 0FFFDh
mov dword ptr [esp + 0Ch], ebp
push esi
and ebp, 0FFFFh
push edi
mov edi, dword ptr [ebx + 0Ch]
mov word ptr [ebx], ax
mov eax, ebp
imul eax, edi
mov edx, dword ptr [ebx + 4]
mov esi, dword ptr [ebx + 010h]
mov dword ptr [ebx + 4], 0
push eax
mov eax, dword ptr ds:[unk_c9a6b0]
mov dword ptr [esp + 01Ch], edx
push eax
call near ptr _RxHeapAlloc
mov cx, word ptr [esp + 01Ch]
or byte ptr [ebx], 1
mov word ptr [ebx + 2], cx
mov ecx, ebp
imul ecx, esi
mov edx, ecx
mov dword ptr [ebx + 0Ch], edi
mov dword ptr [ebx + 010h], esi
mov esi, dword ptr [esp + 020h]
mov edi, eax
mov dword ptr [ebx + 4], eax
shr ecx, 2
mov dword ptr [ebx + 8], eax
add esp, 8
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
pop edi
pop esi
pop ebp
loc_8055b1:
mov eax, dword ptr [ebx + 4]
mov dword ptr [ebx + 8], eax
mov eax, ebx
pop ebx
ret
loc_8055bb:
xor eax, eax
ret
db 090h,090h
.text ends
end
