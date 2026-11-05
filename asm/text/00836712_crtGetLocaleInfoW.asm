.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __chkstk:near
extern __imp__GetLastError@0:byte
extern __imp__GetLocaleInfoA@16:byte
extern __imp__GetLocaleInfoW@16:byte
extern __imp__MultiByteToWideChar@24:byte
extern __try:near
extern _free:near
extern _malloc:near
extern sub_8338f9:near
extern unk_88ded8:byte
extern unk_c9af40:byte
extern unk_c9b0a0:byte
public ___crtGetLocaleInfoW
public loc_836741
public loc_836756
public loc_836776
public loc_83677f
public loc_836792
public loc_8367a7
public loc_8367ae
public loc_8367e1
public loc_8367f7
public loc_836814
public loc_83681a
public loc_83682a
public loc_836836
public loc_836839
.text segment byte public use32 'CODE'
___crtGetLocaleInfoW:
push 018h
push offset unk_88ded8
call near ptr __try
xor edi, edi
xor ebx, ebx
inc ebx
cmp dword ptr ds:[unk_c9b0a0], edi
jne short loc_836756
push edi
push edi
push ebx
push edi
call dword ptr ds:[__imp__GetLocaleInfoW@16]
test eax, eax
je short loc_836741
mov dword ptr ds:[unk_c9b0a0], ebx
jmp short loc_836756
loc_836741:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 078h
jne short loc_836756
mov dword ptr ds:[unk_c9b0a0], 2
loc_836756:
mov eax, dword ptr ds:[unk_c9b0a0]
cmp eax, ebx
jne short loc_836776
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoW@16]
jmp near ptr loc_836839
loc_836776:
cmp eax, 2
je short loc_83677f
cmp eax, edi
jne short loc_8367a7
loc_83677f:
mov dword ptr [ebp - 01Ch], edi
mov dword ptr [ebp - 020h], edi
cmp dword ptr [ebp + 018h], edi
jne short loc_836792
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 018h], eax
loc_836792:
push edi
push edi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoA@16]
mov dword ptr [ebp - 024h], eax
cmp eax, edi
jne short loc_8367ae
loc_8367a7:
xor eax, eax
jmp near ptr loc_836839
loc_8367ae:
mov dword ptr [ebp - 4], edi
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov esi, esp
mov dword ptr [ebp - 028h], esi
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_8367e1
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor edi, edi
xor esi, esi
or dword ptr [ebp - 4], 0FFFFFFFFh
xor ebx, ebx
inc ebx
loc_8367e1:
cmp esi, edi
jne short loc_8367f7
push dword ptr [ebp - 024h]
call near ptr _malloc
pop ecx
mov esi, eax
cmp esi, edi
je short loc_8367a7
mov dword ptr [ebp - 020h], ebx
loc_8367f7:
push dword ptr [ebp - 024h]
push esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoA@16]
test eax, eax
je short loc_83682a
cmp dword ptr [ebp + 014h], edi
jne short loc_836814
push edi
push edi
jmp short loc_83681a
loc_836814:
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
loc_83681a:
push -1
push esi
push ebx
push dword ptr [ebp + 018h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov dword ptr [ebp - 01Ch], eax
loc_83682a:
cmp dword ptr [ebp - 020h], edi
je short loc_836836
push esi
call near ptr _free
pop ecx
loc_836836:
mov eax, dword ptr [ebp - 01Ch]
loc_836839:
lea esp, [ebp - 034h]
call near ptr __SEH_epilog
ret
.text ends
end
