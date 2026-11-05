.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtsetenv:near
extern __imp__WideCharToMultiByte@32:byte
extern _malloc:near
extern unk_c9ac30:byte
public ___wtomb_environ
public loc_82c405
public loc_82c44a
public loc_82c44c
public loc_82c452
.text segment byte public use32 'CODE'
___wtomb_environ:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr ds:[unk_c9ac30]
mov eax, dword ptr [esi]
push edi
xor edi, edi
cmp eax, edi
je short loc_82c44a
mov ebp, dword ptr ds:[__imp__WideCharToMultiByte@32]
loc_82c405:
push edi
push edi
push edi
push edi
push -1
push eax
push edi
push edi
call ebp
mov ebx, eax
cmp ebx, edi
je short loc_82c452
push ebx
call near ptr _malloc
cmp eax, edi
pop ecx
mov dword ptr [esp + 010h], eax
je short loc_82c452
push edi
push edi
push ebx
push eax
push -1
push dword ptr [esi]
push edi
push edi
call ebp
test eax, eax
je short loc_82c452
push edi
push dword ptr [esp + 014h]
call near ptr ___crtsetenv
add esi, 4
mov eax, dword ptr [esi]
cmp eax, edi
pop ecx
pop ecx
jne short loc_82c405
loc_82c44a:
xor eax, eax
loc_82c44c:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_82c452:
or eax, 0FFFFFFFFh
jmp short loc_82c44c
.text ends
end
