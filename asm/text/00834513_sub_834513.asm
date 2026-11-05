.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __chkstk:near
extern __imp__GetCPInfo@8:byte
extern __imp__MultiByteToWideChar@24:byte
extern __imp__WideCharToMultiByte@32:byte
extern __try:near
extern _calloc:near
extern _free:near
extern _memset:near
extern _strlen:near
extern sub_82aad4:near
extern sub_8338f9:near
extern unk_88ddc8:byte
extern unk_8e31bc:byte
public sub_834513
public loc_83457a
public loc_834588
public loc_834594
public loc_834599
public loc_83459c
public loc_8345bb
public loc_8345ff
public loc_834613
public loc_83461a
public loc_834621
public loc_834661
public loc_83467c
public loc_8346af
public loc_8346bc
public loc_8346bf
public loc_8346cb
public loc_8346ce
.text segment byte public use32 'CODE'
sub_834513:
push 038h
push offset unk_88ddc8
call near ptr __try
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 01Ch], eax
xor edi, edi
mov dword ptr [ebp - 020h], edi
mov dword ptr [ebp - 024h], edi
mov eax, dword ptr [ebp + 014h]
mov ebx, dword ptr [eax]
mov dword ptr [ebp - 028h], ebx
mov dword ptr [ebp - 02Ch], edi
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [ebp + 0Ch]
je near ptr loc_8346bc
lea ecx, [ebp - 040h]
push ecx
push eax
mov esi, dword ptr ds:[__imp__GetCPInfo@8]
call esi
test eax, eax
je short loc_83457a
cmp dword ptr [ebp - 040h], 1
jne short loc_83457a
lea eax, [ebp - 040h]
push eax
push dword ptr [ebp + 0Ch]
call esi
test eax, eax
je short loc_83457a
cmp dword ptr [ebp - 040h], 1
jne short loc_83457a
mov dword ptr [ebp - 02Ch], 1
loc_83457a:
cmp dword ptr [ebp - 02Ch], edi
je short loc_834599
cmp ebx, -1
je short loc_834588
mov esi, ebx
jmp short loc_834594
loc_834588:
push dword ptr [ebp + 010h]
call near ptr _strlen
pop ecx
mov esi, eax
inc esi
loc_834594:
mov dword ptr [ebp - 044h], esi
jmp short loc_83459c
loc_834599:
mov esi, dword ptr [ebp - 044h]
loc_83459c:
cmp dword ptr [ebp - 02Ch], edi
jne short loc_8345bb
push edi
push edi
push ebx
push dword ptr [ebp + 010h]
push 1
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov esi, eax
mov dword ptr [ebp - 044h], esi
cmp esi, edi
je short loc_834613
loc_8345bb:
mov dword ptr [ebp - 4], edi
lea eax, [esi + esi*1]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov ebx, esp
mov dword ptr [ebp - 048h], ebx
lea eax, [esi + esi*1]
push eax
push edi
push ebx
call near ptr _memset
add esp, 0Ch
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_8345ff
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor edi, edi
xor ebx, ebx
or dword ptr [ebp - 4], 0FFFFFFFFh
mov esi, dword ptr [ebp - 044h]
loc_8345ff:
cmp ebx, edi
jne short loc_834621
push esi
push 2
call near ptr _calloc
pop ecx
pop ecx
mov ebx, eax
cmp ebx, edi
jne short loc_83461a
loc_834613:
xor eax, eax
jmp near ptr loc_8346ce
loc_83461a:
mov dword ptr [ebp - 024h], 1
loc_834621:
push esi
push ebx
push dword ptr [ebp - 028h]
push dword ptr [ebp + 010h]
push 1
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
je near ptr loc_8346bf
cmp dword ptr [ebp + 018h], edi
je short loc_834661
push edi
push edi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push esi
push ebx
push edi
push dword ptr [ebp + 0Ch]
call dword ptr ds:[__imp__WideCharToMultiByte@32]
test eax, eax
je short loc_8346bf
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 020h], eax
jmp short loc_8346bf
loc_834661:
cmp dword ptr [ebp - 02Ch], edi
jne short loc_83467c
push edi
push edi
push edi
push edi
push esi
push ebx
push edi
push dword ptr [ebp + 0Ch]
call dword ptr ds:[__imp__WideCharToMultiByte@32]
mov esi, eax
cmp esi, edi
je short loc_8346bf
loc_83467c:
push esi
push 1
call near ptr _calloc
pop ecx
pop ecx
mov dword ptr [ebp - 020h], eax
cmp eax, edi
je short loc_8346bf
push edi
push edi
push esi
push eax
push esi
push ebx
push edi
push dword ptr [ebp + 0Ch]
call dword ptr ds:[__imp__WideCharToMultiByte@32]
cmp eax, edi
jne short loc_8346af
push dword ptr [ebp - 020h]
call near ptr _free
pop ecx
mov dword ptr [ebp - 020h], edi
jmp short loc_8346bf
loc_8346af:
cmp dword ptr [ebp - 028h], -1
je short loc_8346bf
mov ecx, dword ptr [ebp + 014h]
mov dword ptr [ecx], eax
jmp short loc_8346bf
loc_8346bc:
mov ebx, dword ptr [ebp - 048h]
loc_8346bf:
cmp dword ptr [ebp - 024h], edi
je short loc_8346cb
push ebx
call near ptr _free
pop ecx
loc_8346cb:
mov eax, dword ptr [ebp - 020h]
loc_8346ce:
lea esp, [ebp - 054h]
mov ecx, dword ptr [ebp - 01Ch]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
call near ptr __SEH_epilog
ret
.text ends
end
