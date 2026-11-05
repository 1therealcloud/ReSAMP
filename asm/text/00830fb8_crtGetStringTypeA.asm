.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String1:byte
extern __SEH_epilog:near
extern __chkstk:near
extern __imp__GetLastError@0:byte
extern __imp__GetStringTypeA@20:byte
extern __imp__GetStringTypeW@16:byte
extern __imp__MultiByteToWideChar@24:byte
extern __try:near
extern _calloc:near
extern _free:near
extern _memset:near
extern sub_8338f9:near
extern sub_8344ca:near
extern sub_834513:near
extern unk_88d620:byte
extern unk_c9af30:byte
extern unk_c9af40:byte
extern unk_c9af48:byte
public ___crtGetStringTypeA
public loc_830fee
public loc_831003
public loc_831035
public loc_8310a6
public loc_8310c1
public loc_8310e9
public loc_8310f6
public loc_8310fb
public loc_831108
public loc_831115
public loc_831121
public loc_831125
public loc_831147
public loc_831167
public loc_831169
.text segment byte public use32 'CODE'
___crtGetStringTypeA:
push 01Ch
push offset unk_88d620
call near ptr __try
xor esi, esi
cmp dword ptr ds:[unk_c9af48], esi
jne short loc_831003
lea eax, [ebp - 01Ch]
push eax
xor edi, edi
inc edi
push edi
push offset String1
push edi
call dword ptr ds:[__imp__GetStringTypeW@16]
test eax, eax
je short loc_830fee
mov dword ptr ds:[unk_c9af48], edi
jmp short loc_831003
loc_830fee:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 078h
jne short loc_831003
mov dword ptr ds:[unk_c9af48], 2
loc_831003:
mov eax, dword ptr ds:[unk_c9af48]
cmp eax, 2
je near ptr loc_8310fb
cmp eax, esi
je near ptr loc_8310fb
cmp eax, 1
jne near ptr loc_831121
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 024h], esi
cmp dword ptr [ebp + 018h], esi
jne short loc_831035
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 018h], eax
loc_831035:
push esi
push esi
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
xor eax, eax
cmp dword ptr [ebp + 020h], esi
setne al
lea eax, [eax*8 + 1]
push eax
push dword ptr [ebp + 018h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov edi, eax
mov dword ptr [ebp - 028h], edi
test edi, edi
je near ptr loc_831121
and dword ptr [ebp - 4], 0
lea ebx, [edi + edi*1]
mov eax, ebx
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov esi, esp
mov dword ptr [ebp - 02Ch], esi
push ebx
push 0
push esi
call near ptr _memset
add esp, 0Ch
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_8310a6
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor esi, esi
or dword ptr [ebp - 4], 0FFFFFFFFh
mov edi, dword ptr [ebp - 028h]
loc_8310a6:
test esi, esi
jne short loc_8310c1
push edi
push 2
call near ptr _calloc
pop ecx
pop ecx
mov esi, eax
test esi, esi
je short loc_831121
mov dword ptr [ebp - 024h], 1
loc_8310c1:
push edi
push esi
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push 1
push dword ptr [ebp + 018h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
je short loc_8310e9
push dword ptr [ebp + 014h]
push eax
push esi
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetStringTypeW@16]
mov dword ptr [ebp - 020h], eax
loc_8310e9:
cmp dword ptr [ebp - 024h], 0
je short loc_8310f6
push esi
call near ptr _free
pop ecx
loc_8310f6:
mov eax, dword ptr [ebp - 020h]
jmp short loc_831169
loc_8310fb:
mov ebx, dword ptr [ebp + 01Ch]
cmp ebx, esi
jne short loc_831108
mov ebx, dword ptr ds:[unk_c9af30]
loc_831108:
mov edi, dword ptr [ebp + 018h]
test edi, edi
jne short loc_831115
mov edi, dword ptr ds:[unk_c9af40]
loc_831115:
push ebx
call near ptr sub_8344ca
pop ecx
cmp eax, -1
jne short loc_831125
loc_831121:
xor eax, eax
jmp short loc_831169
loc_831125:
cmp eax, edi
je short loc_831147
push 0
push 0
lea ecx, [ebp + 010h]
push ecx
push dword ptr [ebp + 0Ch]
push eax
push edi
call near ptr sub_834513
add esp, 018h
mov esi, eax
test esi, esi
je short loc_831121
mov dword ptr [ebp + 0Ch], esi
loc_831147:
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
push ebx
call dword ptr ds:[__imp__GetStringTypeA@20]
mov edi, eax
test esi, esi
je short loc_831167
push esi
call near ptr _free
pop ecx
loc_831167:
mov eax, edi
loc_831169:
lea esp, [ebp - 038h]
call near ptr __SEH_epilog
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
