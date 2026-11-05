.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aSamplerMismatchSampl:byte
extern sub_7899a1:near
public sub_7a66b7
public loc_7a66c7
public loc_7a673f
public loc_7a6748
public loc_7a6751
public loc_7a675a
public loc_7a6763
public loc_7a676c
public loc_7a6773
public loc_7a679f
.text segment byte public use32 'CODE'
sub_7a66b7:
push edi
xor edx, edx
xor edi, edi
cmp dword ptr [ecx + 0Ch], edx
jbe near ptr loc_7a679f
push ebx
push esi
loc_7a66c7:
mov eax, dword ptr [ecx + 018h]
mov ebx, dword ptr [ecx + 014h]
mov dword ptr [ecx + 094h], edx
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ecx + 098h], eax
mov esi, dword ptr [eax + 8]
mov eax, dword ptr [eax]
mov esi, dword ptr [esi]
mov esi, dword ptr [ebx + esi*4]
and eax, 0FF000000h
cmp eax, 044000000h
je short loc_7a6763
cmp eax, 046000000h
je short loc_7a6763
cmp eax, 047000000h
je short loc_7a6763
cmp eax, 040000000h
je short loc_7a6763
cmp eax, 042000000h
je short loc_7a6763
cmp eax, 043000000h
je short loc_7a6763
cmp eax, 048000000h
je short loc_7a6751
cmp eax, 04A000000h
je short loc_7a6751
cmp eax, 04B000000h
je short loc_7a6751
cmp eax, 04C000000h
je short loc_7a673f
cmp eax, 04E000000h
je short loc_7a673f
cmp eax, 04F000000h
jne short loc_7a6773
loc_7a673f:
test byte ptr [esi + 022h], 030h
je short loc_7a6748
xor edi, edi
inc edi
loc_7a6748:
mov dword ptr [esi + 020h], 0400000h
jmp short loc_7a6773
loc_7a6751:
test byte ptr [esi + 022h], 050h
je short loc_7a675a
xor edi, edi
inc edi
loc_7a675a:
mov dword ptr [esi + 020h], 0200000h
jmp short loc_7a6773
loc_7a6763:
test byte ptr [esi + 022h], 060h
je short loc_7a676c
xor edi, edi
inc edi
loc_7a676c:
mov dword ptr [esi + 020h], 0100000h
loc_7a6773:
inc edx
cmp edx, dword ptr [ecx + 0Ch]
jb near ptr loc_7a66c7
test edi, edi
pop esi
pop ebx
je short loc_7a679f
push offset aSamplerMismatchSampl
push 011BBh
push 0
push ecx
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
pop edi
ret
loc_7a679f:
xor eax, eax
pop edi
ret
.text ends
end
