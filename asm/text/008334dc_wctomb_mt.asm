.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern __imp__WideCharToMultiByte@32:byte
public ___wctomb_mt
public loc_8334ed
public loc_833506
public loc_83352b
public loc_833539
.text segment byte public use32 'CODE'
___wctomb_mt:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
push esi
xor esi, esi
cmp ecx, esi
jne short loc_8334ed
xor eax, eax
jmp short loc_833539
loc_8334ed:
mov eax, dword ptr [ebp + 8]
cmp dword ptr [eax + 014h], esi
jne short loc_833506
mov ax, word ptr [ebp + 010h]
cmp ax, 0FFh
ja short loc_83352b
mov byte ptr [ecx], al
xor eax, eax
inc eax
jmp short loc_833539
loc_833506:
lea edx, [ebp + 0Ch]
push edx
push esi
push dword ptr [eax + 028h]
mov dword ptr [ebp + 0Ch], esi
push ecx
push 1
lea ecx, [ebp + 010h]
push ecx
push esi
push dword ptr [eax + 4]
call dword ptr ds:[__imp__WideCharToMultiByte@32]
cmp eax, esi
je short loc_83352b
cmp dword ptr [ebp + 0Ch], esi
je short loc_833539
loc_83352b:
call near ptr __errno
mov dword ptr [eax], 02Ah
or eax, 0FFFFFFFFh
loc_833539:
pop esi
pop ebp
ret
.text ends
end
