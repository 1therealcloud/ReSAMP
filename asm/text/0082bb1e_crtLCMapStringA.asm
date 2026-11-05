.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String1:byte
extern __SEH_epilog:near
extern __chkstk:near
extern __imp__GetLastError@0:byte
extern __imp__LCMapStringA@24:byte
extern __imp__LCMapStringW@24:byte
extern __imp__MultiByteToWideChar@24:byte
extern __imp__WideCharToMultiByte@32:byte
extern __try:near
extern _free:near
extern _malloc:near
extern _memset:near
extern sub_8338f9:near
extern sub_8344ca:near
extern sub_834513:near
extern unk_88be80:byte
extern unk_c9adc8:byte
extern unk_c9af30:byte
extern unk_c9af40:byte
public ___crtLCMapStringA
public loc_82bb57
public loc_82bb6c
public loc_82bb77
public loc_82bb84
public loc_82bb8c
public loc_82bbc3
public loc_82bc2f
public loc_82bc50
public loc_82bcbf
public loc_82bcfd
public loc_82bd1a
public loc_82bd3d
public loc_82bd43
public loc_82bd53
public loc_82bd61
public loc_82bd6f
public loc_82bd76
public loc_82bd8b
public loc_82bd98
public loc_82bda9
public loc_82bdb0
public loc_82be27
public loc_82be52
public loc_82be6f
public loc_82be73
public loc_82be96
public loc_82be99
public loc_82bea7
public loc_82bec1
public loc_82becf
public loc_82bed1
.text segment byte public use32 'CODE'
___crtLCMapStringA:
push 038h
push offset unk_88be80
call near ptr __try
xor ebx, ebx
cmp dword ptr ds:[unk_c9adc8], ebx
jne short loc_82bb6c
push ebx
push ebx
xor esi, esi
inc esi
push esi
push offset String1
push 0100h
push ebx
call dword ptr ds:[__imp__LCMapStringW@24]
test eax, eax
je short loc_82bb57
mov dword ptr ds:[unk_c9adc8], esi
jmp short loc_82bb6c
loc_82bb57:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 078h
jne short loc_82bb6c
mov dword ptr ds:[unk_c9adc8], 2
loc_82bb6c:
cmp dword ptr [ebp + 014h], ebx
jle short loc_82bb8c
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 010h]
loc_82bb77:
dec ecx
cmp byte ptr [eax], bl
je short loc_82bb84
inc eax
cmp ecx, ebx
jne short loc_82bb77
or ecx, 0FFFFFFFFh
loc_82bb84:
or eax, 0FFFFFFFFh
sub eax, ecx
add dword ptr [ebp + 014h], eax
loc_82bb8c:
mov eax, dword ptr ds:[unk_c9adc8]
cmp eax, 2
je near ptr loc_82bd76
cmp eax, ebx
je near ptr loc_82bd76
cmp eax, 1
jne near ptr loc_82bda9
xor edi, edi
mov dword ptr [ebp - 01Ch], edi
mov dword ptr [ebp - 020h], ebx
mov dword ptr [ebp - 024h], ebx
cmp dword ptr [ebp + 020h], ebx
jne short loc_82bbc3
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 020h], eax
loc_82bbc3:
push ebx
push ebx
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
xor eax, eax
cmp dword ptr [ebp + 024h], ebx
setne al
lea eax, [eax*8 + 1]
push eax
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov esi, eax
mov dword ptr [ebp - 028h], esi
cmp esi, ebx
je near ptr loc_82bda9
mov dword ptr [ebp - 4], 1
lea eax, [esi + esi*1]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov eax, esp
mov dword ptr [ebp - 02Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_82bc2f
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor ebx, ebx
mov dword ptr [ebp - 02Ch], ebx
or dword ptr [ebp - 4], 0FFFFFFFFh
mov edi, dword ptr [ebp - 01Ch]
mov esi, dword ptr [ebp - 028h]
loc_82bc2f:
cmp dword ptr [ebp - 02Ch], ebx
jne short loc_82bc50
lea eax, [esi + esi*1]
push eax
call near ptr _malloc
pop ecx
mov dword ptr [ebp - 02Ch], eax
cmp eax, ebx
je near ptr loc_82bda9
mov dword ptr [ebp - 020h], 1
loc_82bc50:
push esi
push dword ptr [ebp - 02Ch]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push 1
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
je near ptr loc_82bd53
push ebx
push ebx
push esi
push dword ptr [ebp - 02Ch]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__LCMapStringW@24]
mov edi, eax
mov dword ptr [ebp - 01Ch], edi
cmp edi, ebx
je near ptr loc_82bd53
test byte ptr [ebp + 0Dh], 4
je short loc_82bcbf
cmp dword ptr [ebp + 01Ch], ebx
je near ptr loc_82bd53
cmp edi, dword ptr [ebp + 01Ch]
jg near ptr loc_82bd53
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push esi
push dword ptr [ebp - 02Ch]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__LCMapStringW@24]
jmp near ptr loc_82bd53
loc_82bcbf:
mov dword ptr [ebp - 4], 2
lea eax, [edi + edi*1]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov eax, esp
mov dword ptr [ebp - 030h], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_82bcfd
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor ebx, ebx
mov dword ptr [ebp - 030h], ebx
or dword ptr [ebp - 4], 0FFFFFFFFh
mov edi, dword ptr [ebp - 01Ch]
mov esi, dword ptr [ebp - 028h]
loc_82bcfd:
cmp dword ptr [ebp - 030h], ebx
jne short loc_82bd1a
lea eax, [edi + edi*1]
push eax
call near ptr _malloc
pop ecx
mov dword ptr [ebp - 030h], eax
cmp eax, ebx
je short loc_82bd53
mov dword ptr [ebp - 024h], 1
loc_82bd1a:
push edi
push dword ptr [ebp - 030h]
push esi
push dword ptr [ebp - 02Ch]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__LCMapStringW@24]
test eax, eax
je short loc_82bd53
push ebx
push ebx
cmp dword ptr [ebp + 01Ch], ebx
jne short loc_82bd3d
push ebx
push ebx
jmp short loc_82bd43
loc_82bd3d:
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
loc_82bd43:
push edi
push dword ptr [ebp - 030h]
push ebx
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__WideCharToMultiByte@32]
mov edi, eax
loc_82bd53:
cmp dword ptr [ebp - 024h], ebx
je short loc_82bd61
push dword ptr [ebp - 030h]
call near ptr _free
pop ecx
loc_82bd61:
cmp dword ptr [ebp - 020h], ebx
je short loc_82bd6f
push dword ptr [ebp - 02Ch]
call near ptr _free
pop ecx
loc_82bd6f:
mov eax, edi
jmp near ptr loc_82bed1
loc_82bd76:
mov dword ptr [ebp - 034h], ebx
xor edi, edi
mov dword ptr [ebp - 038h], ebx
cmp dword ptr [ebp + 8], ebx
jne short loc_82bd8b
mov eax, dword ptr ds:[unk_c9af30]
mov dword ptr [ebp + 8], eax
loc_82bd8b:
cmp dword ptr [ebp + 020h], ebx
jne short loc_82bd98
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 020h], eax
loc_82bd98:
push dword ptr [ebp + 8]
call near ptr sub_8344ca
pop ecx
mov dword ptr [ebp - 03Ch], eax
cmp eax, -1
jne short loc_82bdb0
loc_82bda9:
xor eax, eax
jmp near ptr loc_82bed1
loc_82bdb0:
cmp eax, dword ptr [ebp + 020h]
je near ptr loc_82bea7
push ebx
push ebx
lea ecx, [ebp + 014h]
push ecx
push dword ptr [ebp + 010h]
push eax
push dword ptr [ebp + 020h]
call near ptr sub_834513
add esp, 018h
mov dword ptr [ebp - 034h], eax
cmp eax, ebx
je short loc_82bda9
push ebx
push ebx
push dword ptr [ebp + 014h]
push eax
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__LCMapStringA@24]
mov esi, eax
mov dword ptr [ebp - 040h], esi
cmp esi, ebx
je near ptr loc_82be96
mov dword ptr [ebp - 4], ebx
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov edi, esp
mov dword ptr [ebp - 044h], edi
push esi
push ebx
push edi
call near ptr _memset
add esp, 0Ch
jmp short loc_82be27
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor ebx, ebx
xor edi, edi
loc_82be27:
or dword ptr [ebp - 4], 0FFFFFFFFh
cmp edi, ebx
jne short loc_82be52
push dword ptr [ebp - 040h]
call near ptr _malloc
pop ecx
mov edi, eax
cmp edi, ebx
je short loc_82be6f
push dword ptr [ebp - 040h]
push ebx
push edi
call near ptr _memset
add esp, 0Ch
mov dword ptr [ebp - 038h], 1
loc_82be52:
push dword ptr [ebp - 040h]
push edi
push dword ptr [ebp + 014h]
push dword ptr [ebp - 034h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__LCMapStringA@24]
mov dword ptr [ebp - 040h], eax
cmp eax, ebx
jne short loc_82be73
loc_82be6f:
xor esi, esi
jmp short loc_82be99
loc_82be73:
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
lea eax, [ebp - 040h]
push eax
push edi
push dword ptr [ebp + 020h]
push dword ptr [ebp - 03Ch]
call near ptr sub_834513
add esp, 018h
mov esi, eax
neg esi
sbb esi, esi
neg esi
jmp short loc_82be99
loc_82be96:
mov esi, dword ptr [ebp - 048h]
loc_82be99:
cmp dword ptr [ebp - 038h], ebx
je short loc_82bec1
push edi
call near ptr _free
pop ecx
jmp short loc_82bec1
loc_82bea7:
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__LCMapStringA@24]
mov esi, eax
loc_82bec1:
cmp dword ptr [ebp - 034h], ebx
je short loc_82becf
push dword ptr [ebp - 034h]
call near ptr _free
pop ecx
loc_82becf:
mov eax, esi
loc_82bed1:
lea esp, [ebp - 054h]
call near ptr __SEH_epilog
ret
.text ends
end
