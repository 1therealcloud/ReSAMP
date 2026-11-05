.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtGetLocaleInfoA:near
extern ___crtGetLocaleInfoW:near
extern __imp__GetLastError@0:byte
extern _free:near
extern _isdigit:near
extern _malloc:near
extern strncpy:near
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9b070:byte
extern unk_c9b078:byte
public sub_835996
public loc_835a30
public loc_835a45
public loc_835a4c
public loc_835a4f
public loc_835a5f
public loc_835a78
public loc_835a9d
public loc_835ac3
.text segment byte public use32 'CODE'
sub_835996:
push ebp
mov ebp, esp
sub esp, 084h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
xor ebx, ebx
cmp dword ptr [ebp + 8], 1
mov dword ptr [ebp - 4], eax
push edi
jne near ptr loc_835a78
push ebx
push 080h
lea eax, [ebp - 084h]
push eax
push dword ptr [ebp + 010h]
lea edi, [ebp - 084h]
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], ebx
call near ptr ___crtGetLocaleInfoA
mov esi, eax
add esp, 014h
cmp esi, ebx
jne short loc_835a30
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 07Ah
jne short loc_835a4c
push ebx
push ebx
push ebx
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
call near ptr ___crtGetLocaleInfoA
mov esi, eax
add esp, 014h
cmp esi, ebx
je short loc_835a4c
push esi
call near ptr _malloc
mov edi, eax
cmp edi, ebx
pop ecx
je short loc_835a4c
push ebx
push esi
push edi
push dword ptr [ebp + 010h]
mov dword ptr [ebp + 8], 1
push dword ptr [ebp + 0Ch]
call near ptr ___crtGetLocaleInfoA
mov esi, eax
add esp, 014h
cmp esi, ebx
je short loc_835a45
loc_835a30:
push esi
call near ptr _malloc
cmp eax, ebx
pop ecx
mov ecx, dword ptr [ebp + 014h]
mov dword ptr [ecx], eax
jne short loc_835a5f
cmp dword ptr [ebp + 8], ebx
je short loc_835a4c
loc_835a45:
push edi
call near ptr _free
pop ecx
loc_835a4c:
or eax, 0FFFFFFFFh
loc_835a4f:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
loc_835a5f:
push esi
push edi
push eax
call near ptr strncpy
add esp, 0Ch
cmp dword ptr [ebp + 8], ebx
je short loc_835ac3
push edi
call near ptr _free
pop ecx
jmp short loc_835ac3
loc_835a78:
cmp dword ptr [ebp + 8], ebx
jne short loc_835a4c
push ebx
push 4
mov edi, offset unk_c9b070
push edi
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
call near ptr ___crtGetLocaleInfoW
add esp, 014h
test eax, eax
je short loc_835a4c
mov esi, dword ptr [ebp + 014h]
mov byte ptr [esi], bl
loc_835a9d:
mov bl, byte ptr [edi]
movzx eax, bl
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_835ac3
mov al, byte ptr [esi]
mov cl, 0Ah
imul cl
add al, bl
sub al, 030h
inc edi
inc edi
cmp edi, offset unk_c9b078
mov byte ptr [esi], al
jl short loc_835a9d
loc_835ac3:
xor eax, eax
jmp short loc_835a4f
.text ends
end
