.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_16:byte
extern sub_7899a1:near
public sub_7af92a
public loc_7af958
public loc_7af966
public loc_7af974
public loc_7af982
public loc_7af990
public loc_7af99b
public loc_7af9a4
public loc_7af9b2
public loc_7af9b9
public loc_7af9dd
public loc_7af9e4
public loc_7af9eb
public loc_7af9f0
public loc_7afa16
public loc_7afa1f
public loc_7afa37
public loc_7afa44
public loc_7afa57
public loc_7afa76
.text segment byte public use32 'CODE'
sub_7af92a:
push ebp
mov ebp, esp
push ecx
push ecx
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx]
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 014h]
mov eax, dword ptr [edi + eax*4]
mov eax, dword ptr [eax + 020h]
xor ecx, ecx
test ah, 4
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], ecx
je short loc_7af958
mov dword ptr [ebp - 4], 01000000h
jmp short loc_7af99b
loc_7af958:
test ah, 8
je short loc_7af966
mov dword ptr [ebp - 4], 02000000h
jmp short loc_7af99b
loc_7af966:
test ah, 010h
je short loc_7af974
mov dword ptr [ebp - 4], 03000000h
jmp short loc_7af99b
loc_7af974:
test ah, 020h
je short loc_7af982
mov dword ptr [ebp - 4], 0F000000h
jmp short loc_7af99b
loc_7af982:
test ah, 040h
je short loc_7af990
mov dword ptr [ebp - 4], 0E000000h
jmp short loc_7af99b
loc_7af990:
test ah, ah
jns short loc_7af99b
mov dword ptr [ebp - 4], 0D000000h
loc_7af99b:
test ah, 2
je short loc_7af9a4
or byte ptr [ebp - 2], 010h
loc_7af9a4:
cmp dword ptr [ebp + 014h], ecx
je short loc_7af9b2
mov dword ptr [ebp - 8], 0F0000h
jmp short loc_7afa1f
loc_7af9b2:
xor edi, edi
cmp dword ptr [ebp + 0Ch], ecx
jbe short loc_7afa1f
loc_7af9b9:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + edi*4]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 0Ch]
xor ecx, ecx
xor ebx, ebx
sub eax, ecx
je short loc_7af9eb
dec eax
je short loc_7af9e4
dec eax
je short loc_7af9dd
dec eax
jne short loc_7af9f0
mov ebx, 080000h
jmp short loc_7af9f0
loc_7af9dd:
mov ebx, 040000h
jmp short loc_7af9f0
loc_7af9e4:
mov ebx, 020000h
jmp short loc_7af9f0
loc_7af9eb:
mov ebx, 010000h
loc_7af9f0:
test dword ptr [ebp - 8], ebx
je short loc_7afa16
mov eax, dword ptr [esi + 098h]
push offset aInternalErr_16
push 012D5h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
mov edx, dword ptr [ebp + 8]
add esp, 010h
xor ecx, ecx
loc_7afa16:
or dword ptr [ebp - 8], ebx
inc edi
cmp edi, dword ptr [ebp + 0Ch]
jb short loc_7af9b9
loc_7afa1f:
test byte ptr [esi + 092h], 040h
je short loc_7afa44
test byte ptr [ebp - 6], 8
jne short loc_7afa37
mov dword ptr [ebp - 8], 070000h
jmp short loc_7afa44
loc_7afa37:
test byte ptr [ebp - 6], 7
je short loc_7afa44
mov dword ptr [ebp - 8], 0F0000h
loc_7afa44:
test byte ptr [esi + 034h], 1
je short loc_7afa76
cmp dword ptr [esi + 0B8h], ecx
je short loc_7afa76
cmp dword ptr [ebp + 0Ch], ecx
jbe short loc_7afa76
loc_7afa57:
mov eax, dword ptr [esi + 0BCh]
mov ebx, dword ptr [edx + ecx*4]
mov edi, dword ptr [esi + 0B8h]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*2]
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
mov dword ptr [edi + eax*4 - 010h], ebx
jb short loc_7afa57
loc_7afa76:
mov eax, dword ptr [ebp - 4]
or eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + 010h]
pop edi
pop esi
mov dword ptr [ecx], eax
xor eax, eax
pop ebx
leave
ret 010h
.text ends
end
