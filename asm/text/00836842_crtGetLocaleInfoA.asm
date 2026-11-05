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
extern __imp__WideCharToMultiByte@32:byte
extern __try:near
extern _free:near
extern _malloc:near
extern sub_8338f9:near
extern unk_88dee8:byte
extern unk_c9af40:byte
extern unk_c9b0a4:byte
public ___crtGetLocaleInfoA
public loc_836871
public loc_836886
public loc_8368b4
public loc_8368cb
public loc_8368d2
public loc_836908
public loc_836923
public loc_836940
public loc_836946
public loc_836956
public loc_836962
public loc_836967
public loc_836979
.text segment byte public use32 'CODE'
___crtGetLocaleInfoA:
push 018h
push offset unk_88dee8
call near ptr __try
xor esi, esi
cmp dword ptr ds:[unk_c9b0a4], esi
jne short loc_836886
push esi
push esi
xor edi, edi
inc edi
push edi
push esi
call dword ptr ds:[__imp__GetLocaleInfoW@16]
test eax, eax
je short loc_836871
mov dword ptr ds:[unk_c9b0a4], edi
jmp short loc_836886
loc_836871:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 078h
jne short loc_836886
mov dword ptr ds:[unk_c9b0a4], 2
loc_836886:
mov eax, dword ptr ds:[unk_c9b0a4]
cmp eax, 2
je near ptr loc_836967
cmp eax, esi
je near ptr loc_836967
cmp eax, 1
jne short loc_8368cb
mov dword ptr [ebp - 01Ch], esi
mov dword ptr [ebp - 020h], esi
cmp dword ptr [ebp + 018h], esi
jne short loc_8368b4
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 018h], eax
loc_8368b4:
push esi
push esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoW@16]
mov ebx, eax
mov dword ptr [ebp - 024h], ebx
cmp ebx, esi
jne short loc_8368d2
loc_8368cb:
xor eax, eax
jmp near ptr loc_836979
loc_8368d2:
mov dword ptr [ebp - 4], esi
lea eax, [ebx + ebx*1]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov edi, esp
mov dword ptr [ebp - 028h], edi
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_836908
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor esi, esi
xor edi, edi
or dword ptr [ebp - 4], 0FFFFFFFFh
mov ebx, dword ptr [ebp - 024h]
loc_836908:
cmp edi, esi
jne short loc_836923
lea eax, [ebx + ebx*1]
push eax
call near ptr _malloc
pop ecx
mov edi, eax
cmp edi, esi
je short loc_8368cb
mov dword ptr [ebp - 020h], 1
loc_836923:
push ebx
push edi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoW@16]
test eax, eax
je short loc_836956
push esi
push esi
cmp dword ptr [ebp + 014h], esi
jne short loc_836940
push esi
push esi
jmp short loc_836946
loc_836940:
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
loc_836946:
push -1
push edi
push esi
push dword ptr [ebp + 018h]
call dword ptr ds:[__imp__WideCharToMultiByte@32]
mov dword ptr [ebp - 01Ch], eax
loc_836956:
cmp dword ptr [ebp - 020h], esi
je short loc_836962
push edi
call near ptr _free
pop ecx
loc_836962:
mov eax, dword ptr [ebp - 01Ch]
jmp short loc_836979
loc_836967:
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoA@16]
loc_836979:
lea esp, [ebp - 034h]
call near ptr __SEH_epilog
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
