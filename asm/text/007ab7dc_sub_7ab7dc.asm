.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotMapExpressionT:byte
extern sub_7899a1:near
extern sub_7aa55b:near
extern sub_7aa81b:near
extern sub_7aaa1f:near
extern sub_7ab769:near
extern sub_7af452:near
extern sub_7b4298:near
extern sub_7b4383:near
extern sub_7b4495:near
extern sub_7b4533:near
extern sub_7b4668:near
extern sub_7b4a64:near
extern sub_7b4b58:near
extern sub_7b4bba:near
extern sub_7b4c34:near
extern sub_7b4c3c:near
extern sub_7b4c44:near
extern sub_7b4c4c:near
extern sub_7b4c54:near
extern sub_7b4c5c:near
extern sub_7b4c64:near
extern sub_7b4c6c:near
extern sub_7b4d0e:near
extern sub_7b4d1e:near
extern sub_7b4d26:near
public sub_7ab7dc
public loc_7ab7f7
public loc_7ab81f
public loc_7ab88f
public loc_7ab89b
public loc_7ab8a7
public loc_7ab8b3
public loc_7ab8bf
public loc_7ab8cb
public loc_7ab8d7
public loc_7ab911
public loc_7ab91d
public loc_7ab929
public loc_7ab935
public loc_7ab941
public loc_7ab94d
public loc_7ab959
public loc_7ab98d
public loc_7ab996
public loc_7ab99f
public loc_7ab9a8
public loc_7ab9b1
public loc_7ab9ba
public loc_7ab9c3
public loc_7ab9f6
public loc_7ab9ff
public loc_7aba06
public loc_7aba17
public loc_7aba19
public loc_7aba1e
.text segment byte public use32 'CODE'
sub_7ab7dc:
push ebx
push ebp
push esi
push edi
mov esi, ecx
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe near ptr loc_7aba17
mov ebx, 025000000h
mov ebp, 0F4000000h
loc_7ab7f7:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax + 034h]
test eax, eax
je short loc_7ab81f
cmp dword ptr [eax + 4], 0Ch
jne short loc_7ab81f
add eax, 030h
mov dword ptr [esi + 09Ch], eax
loc_7ab81f:
mov ecx, esi
call near ptr sub_7ab769
test eax, eax
jl near ptr loc_7aba19
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, ebx
ja near ptr loc_7ab959
je near ptr loc_7ab94d
mov ecx, 015000000h
cmp eax, ecx
ja near ptr loc_7ab8d7
je short loc_7ab8cb
test eax, eax
je short loc_7ab8bf
cmp eax, 010000000h
je short loc_7ab8b3
cmp eax, 011000000h
je short loc_7ab8a7
cmp eax, 012000000h
je short loc_7ab89b
cmp eax, 013000000h
je short loc_7ab88f
cmp eax, 014000000h
jne near ptr loc_7aba1e
mov ecx, esi
call near ptr sub_7aa81b
jmp near ptr loc_7aba06
loc_7ab88f:
mov ecx, esi
call near ptr sub_7aa55b
jmp near ptr loc_7aba06
loc_7ab89b:
mov ecx, esi
call near ptr sub_7b4b58
jmp near ptr loc_7aba06
loc_7ab8a7:
mov ecx, esi
call near ptr sub_7b4298
jmp near ptr loc_7aba06
loc_7ab8b3:
mov ecx, esi
call near ptr sub_7b4a64
jmp near ptr loc_7aba06
loc_7ab8bf:
mov ecx, esi
call near ptr sub_7af452
jmp near ptr loc_7aba06
loc_7ab8cb:
mov ecx, esi
call near ptr sub_7aaa1f
jmp near ptr loc_7aba06
loc_7ab8d7:
cmp eax, 016000000h
je short loc_7ab941
cmp eax, 020000000h
je short loc_7ab935
cmp eax, 021000000h
je short loc_7ab929
cmp eax, 022000000h
je short loc_7ab91d
cmp eax, 023000000h
je short loc_7ab911
cmp eax, 024000000h
jne near ptr loc_7aba1e
mov ecx, esi
call near ptr sub_7b4c54
jmp near ptr loc_7aba06
loc_7ab911:
mov ecx, esi
call near ptr sub_7b4c4c
jmp near ptr loc_7aba06
loc_7ab91d:
mov ecx, esi
call near ptr sub_7b4c44
jmp near ptr loc_7aba06
loc_7ab929:
mov ecx, esi
call near ptr sub_7b4c3c
jmp near ptr loc_7aba06
loc_7ab935:
mov ecx, esi
call near ptr sub_7b4c34
jmp near ptr loc_7aba06
loc_7ab941:
mov ecx, esi
call near ptr sub_7b4bba
jmp near ptr loc_7aba06
loc_7ab94d:
mov ecx, esi
call near ptr sub_7b4c5c
jmp near ptr loc_7aba06
loc_7ab959:
cmp eax, ebp
ja short loc_7ab9c3
je short loc_7ab98d
cmp eax, 030000000h
je short loc_7ab9ba
cmp eax, 033000000h
je short loc_7ab9b1
cmp eax, 0F0000000h
je short loc_7ab9a8
cmp eax, 0F1000000h
je short loc_7ab99f
cmp eax, 0F2000000h
je short loc_7ab996
cmp eax, 0F3000000h
jne near ptr loc_7aba1e
loc_7ab98d:
mov ecx, esi
call near ptr sub_7b4d26
jmp short loc_7aba06
loc_7ab996:
mov ecx, esi
call near ptr sub_7b4495
jmp short loc_7aba06
loc_7ab99f:
mov ecx, esi
call near ptr sub_7b4383
jmp short loc_7aba06
loc_7ab9a8:
mov ecx, esi
call near ptr sub_7b4d1e
jmp short loc_7aba06
loc_7ab9b1:
mov ecx, esi
call near ptr sub_7b4d0e
jmp short loc_7aba06
loc_7ab9ba:
mov ecx, esi
call near ptr sub_7b4c6c
jmp short loc_7aba06
loc_7ab9c3:
cmp eax, 0F5000000h
je short loc_7ab9ff
cmp eax, 0F6000000h
je short loc_7ab9ff
cmp eax, 0F7000000h
je short loc_7ab9f6
cmp eax, 0F8000000h
je short loc_7ab9f6
cmp eax, 0F9000000h
je short loc_7ab9f6
cmp eax, 0FB000000h
jne short loc_7aba1e
mov ecx, esi
call near ptr sub_7b4c64
jmp short loc_7aba06
loc_7ab9f6:
mov ecx, esi
call near ptr sub_7b4668
jmp short loc_7aba06
loc_7ab9ff:
mov ecx, esi
call near ptr sub_7b4533
loc_7aba06:
cmp eax, 080004001h
je short loc_7aba1e
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb near ptr loc_7ab7f7
loc_7aba17:
xor eax, eax
loc_7aba19:
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7aba1e:
mov eax, dword ptr [esi + 098h]
push offset aCannotMapExpressionT
push 011B4h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004001h
jmp short loc_7aba19
.text ends
end
