.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e6870
public loc_7e68bc
public loc_7e68f9
public loc_7e6913
public loc_7e6927
public loc_7e6929
public loc_7e693c
public loc_7e6971
public loc_7e6986
public loc_7e6994
public loc_7e69c5
public loc_7e69d1
public loc_7e69d5
public loc_7e69e6
public loc_7e69ea
public loc_7e69fd
public loc_7e6a35
public loc_7e6a4a
public loc_7e6a58
public loc_7e6a89
public loc_7e6a95
public loc_7e6a99
public loc_7e6aaa
public loc_7e6aae
public loc_7e6ac1
public loc_7e6af9
public loc_7e6b0e
public loc_7e6b18
public loc_7e6b49
public loc_7e6b55
public loc_7e6b59
public loc_7e6b6a
public loc_7e6b6e
public loc_7e6b79
.text segment byte public use32 'CODE'
sub_7e6870:
mov eax, dword ptr [esp + 0Ch]
sub esp, 8
xor ecx, ecx
cmp eax, 0FFh
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebp
push esi
mov cl, byte ptr [eax + 010Bh]
push edi
jne short loc_7e68bc
imul ecx, dword ptr [eax + 0C8h]
mov esi, dword ptr [eax + 0ECh]
mov edi, dword ptr [esp + 020h]
add ecx, 7
shr ecx, 3
mov eax, ecx
inc esi
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e68bc:
mov edx, ecx
dec edx
je near ptr loc_7e6ac1
dec edx
je near ptr loc_7e69fd
sub edx, 2
je short loc_7e693c
mov edx, dword ptr [eax + 0ECh]
mov edi, dword ptr [esp + 020h]
shr ecx, 3
mov ebp, ecx
mov ecx, dword ptr [eax + 0C8h]
inc edx
mov dword ptr [esp + 020h], edi
test ecx, ecx
mov al, 080h
jbe near ptr loc_7e6b79
mov dword ptr [esp + 01Ch], ecx
loc_7e68f9:
mov cl, byte ptr [esp + 024h]
db 084h,0C1h ; test cl, al
je short loc_7e6913
mov ecx, ebp
mov esi, edx
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
loc_7e6913:
mov edi, dword ptr [esp + 020h]
add edx, ebp
add edi, ebp
cmp al, 1
mov dword ptr [esp + 020h], edi
jne short loc_7e6927
mov al, 080h
jmp short loc_7e6929
loc_7e6927:
shr al, 1
loc_7e6929:
mov ecx, dword ptr [esp + 01Ch]
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne short loc_7e68f9
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e693c:
mov edi, dword ptr [eax + 0ECh]
mov edx, dword ptr [eax + 070h]
mov esi, dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 0C8h]
inc edi
mov dword ptr [esp + 020h], 080h
test edx, 010000h
je short loc_7e6971
mov eax, 4
xor ebp, ebp
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 010h], eax
jmp short loc_7e6986
loc_7e6971:
mov ebp, 4
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 010h], 0FFFFFFFCh
loc_7e6986:
test ecx, ecx
mov edx, ebp
jbe near ptr loc_7e6b79
mov dword ptr [esp + 014h], ecx
loc_7e6994:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
db 085h,0C8h ; test eax, ecx
je short loc_7e69c5
xor eax, eax
mov cl, dl
mov al, byte ptr [edi]
mov ebx, 0F0Fh
shr eax, cl
mov ecx, 4
sub ecx, edx
sar ebx, cl
mov cl, byte ptr [esi]
and eax, 0Fh
and bl, cl
mov ecx, edx
shl al, cl
or bl, al
mov byte ptr [esi], bl
loc_7e69c5:
cmp edx, dword ptr [esp + 01Ch]
jne short loc_7e69d1
inc edi
mov edx, ebp
inc esi
jmp short loc_7e69d5
loc_7e69d1:
add edx, dword ptr [esp + 010h]
loc_7e69d5:
cmp dword ptr [esp + 020h], 1
jne short loc_7e69e6
mov dword ptr [esp + 020h], 080h
jmp short loc_7e69ea
loc_7e69e6:
sar dword ptr [esp + 020h], 1
loc_7e69ea:
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_7e6994
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e69fd:
mov edi, dword ptr [eax + 0ECh]
mov edx, dword ptr [eax + 070h]
mov esi, dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 0C8h]
inc edi
mov dword ptr [esp + 020h], 080h
test edx, 010000h
je short loc_7e6a35
xor ebp, ebp
mov dword ptr [esp + 01Ch], 6
mov dword ptr [esp + 014h], 2
jmp short loc_7e6a4a
loc_7e6a35:
mov ebp, 6
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 014h], 0FFFFFFFEh
loc_7e6a4a:
test ecx, ecx
mov edx, ebp
jbe near ptr loc_7e6b79
mov dword ptr [esp + 010h], ecx
loc_7e6a58:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
db 085h,0C1h ; test ecx, eax
je short loc_7e6a89
xor eax, eax
mov cl, dl
mov al, byte ptr [edi]
mov ebx, 03F3Fh
shr eax, cl
mov ecx, 6
sub ecx, edx
sar ebx, cl
mov cl, byte ptr [esi]
and eax, 3
and bl, cl
mov ecx, edx
shl al, cl
or bl, al
mov byte ptr [esi], bl
loc_7e6a89:
cmp edx, dword ptr [esp + 01Ch]
jne short loc_7e6a95
inc edi
mov edx, ebp
inc esi
jmp short loc_7e6a99
loc_7e6a95:
add edx, dword ptr [esp + 014h]
loc_7e6a99:
cmp dword ptr [esp + 020h], 1
jne short loc_7e6aaa
mov dword ptr [esp + 020h], 080h
jmp short loc_7e6aae
loc_7e6aaa:
sar dword ptr [esp + 020h], 1
loc_7e6aae:
mov eax, dword ptr [esp + 010h]
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_7e6a58
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e6ac1:
mov esi, dword ptr [eax + 0ECh]
mov edx, dword ptr [eax + 070h]
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 0C8h]
inc esi
mov dword ptr [esp + 020h], 080h
test edx, 010000h
je short loc_7e6af9
xor ebp, ebp
mov dword ptr [esp + 01Ch], 7
mov dword ptr [esp + 014h], 1
jmp short loc_7e6b0e
loc_7e6af9:
mov ebp, 7
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 014h], 0FFFFFFFFh
loc_7e6b0e:
test ecx, ecx
mov edx, ebp
jbe short loc_7e6b79
mov dword ptr [esp + 010h], ecx
loc_7e6b18:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
db 085h,0C8h ; test eax, ecx
je short loc_7e6b49
xor eax, eax
mov cl, dl
mov al, byte ptr [esi]
mov ebx, 07F7Fh
shr eax, cl
mov ecx, 7
sub ecx, edx
sar ebx, cl
mov cl, byte ptr [edi]
and eax, 1
and bl, cl
mov ecx, edx
shl al, cl
or bl, al
mov byte ptr [edi], bl
loc_7e6b49:
cmp edx, dword ptr [esp + 01Ch]
jne short loc_7e6b55
inc esi
mov edx, ebp
inc edi
jmp short loc_7e6b59
loc_7e6b55:
add edx, dword ptr [esp + 014h]
loc_7e6b59:
cmp dword ptr [esp + 020h], 1
jne short loc_7e6b6a
mov dword ptr [esp + 020h], 080h
jmp short loc_7e6b6e
loc_7e6b6a:
sar dword ptr [esp + 020h], 1
loc_7e6b6e:
mov eax, dword ptr [esp + 010h]
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_7e6b18
loc_7e6b79:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
