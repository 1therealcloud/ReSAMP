.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aExtraInteriorS:byte
extern aInvalidCharact:byte
extern aKeywordLengthM:byte
extern aLeadingSpacesR:byte
extern aTrailingSpaces:byte
extern aZeroLengthKe_0:byte
extern aZeroLengthKeyw:byte
extern sub_7d3510:near
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7dcab0
public loc_7dcb04
public loc_7dcb12
public loc_7dcb16
public loc_7dcb2b
public loc_7dcb34
public loc_7dcb5e
public loc_7dcb6a
public loc_7dcb86
public loc_7dcb8f
public loc_7dcb9a
public loc_7dcbac
public loc_7dcbb7
public loc_7dcbbc
public loc_7dcbc4
public loc_7dcbde
public loc_7dcc04
public loc_7dcc26
public loc_7dcc2d
.text segment byte public use32 'CODE'
sub_7dcab0:
push ecx
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [esp + 018h]
test ebx, ebx
push edi
mov dword ptr [esp + 0Ch], 0
mov dword ptr [ebp], 0
je near ptr loc_7dcc2d
mov edi, ebx
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
mov edi, ecx
je near ptr loc_7dcc2d
mov ecx, dword ptr [esp + 014h]
lea eax, [edi + 2]
push esi
push eax
push ecx
call near ptr sub_7debd0
mov dword ptr [ebp], eax
mov esi, eax
mov al, byte ptr [ebx]
add esp, 8
test al, al
je short loc_7dcb34
loc_7dcb04:
mov al, byte ptr [ebx]
cmp al, 020h
jl short loc_7dcb16
cmp al, 07Eh
jle short loc_7dcb12
cmp al, 0A1h
jb short loc_7dcb16
loc_7dcb12:
mov byte ptr [esi], al
jmp short loc_7dcb2b
loc_7dcb16:
mov edx, dword ptr [esp + 018h]
push offset aInvalidCharact
push edx
call near ptr sub_7d3510
add esp, 8
mov byte ptr [esi], 020h
loc_7dcb2b:
mov al, byte ptr [ebx + 1]
inc ebx
inc esi
test al, al
jne short loc_7dcb04
loc_7dcb34:
mov byte ptr [esi], 0
mov eax, dword ptr [ebp]
mov ebx, dword ptr [esp + 018h]
lea esi, [eax + edi*1 - 1]
mov al, byte ptr [eax + edi*1 - 1]
cmp al, 020h
jne short loc_7dcb6a
push offset aTrailingSpaces
push ebx
call near ptr sub_7d3510
mov al, byte ptr [esi]
add esp, 8
cmp al, 020h
jne short loc_7dcb6a
loc_7dcb5e:
mov byte ptr [esi], 0
mov al, byte ptr [esi - 1]
dec esi
dec edi
cmp al, 020h
je short loc_7dcb5e
loc_7dcb6a:
mov esi, dword ptr [ebp]
cmp byte ptr [esi], 020h
jne short loc_7dcb8f
push offset aLeadingSpacesR
push ebx
call near ptr sub_7d3510
mov al, byte ptr [esi]
add esp, 8
cmp al, 020h
jne short loc_7dcb8f
loc_7dcb86:
mov al, byte ptr [esi + 1]
inc esi
dec edi
cmp al, 020h
je short loc_7dcb86
loc_7dcb8f:
mov al, byte ptr [esi]
mov ecx, dword ptr [ebp]
xor edx, edx
test al, al
je short loc_7dcbc4
loc_7dcb9a:
cmp al, 020h
jne short loc_7dcbb7
test edx, edx
jne short loc_7dcbac
mov byte ptr [ecx], al
inc ecx
mov edx, 1
jmp short loc_7dcbbc
loc_7dcbac:
dec edi
mov dword ptr [esp + 010h], 1
jmp short loc_7dcbbc
loc_7dcbb7:
mov byte ptr [ecx], al
inc ecx
xor edx, edx
loc_7dcbbc:
mov al, byte ptr [esi + 1]
inc esi
test al, al
jne short loc_7dcb9a
loc_7dcbc4:
mov eax, dword ptr [esp + 010h]
mov byte ptr [ecx], 0
test eax, eax
pop esi
je short loc_7dcbde
push offset aExtraInteriorS
push ebx
call near ptr sub_7d3510
add esp, 8
loc_7dcbde:
test edi, edi
jne short loc_7dcc04
mov ecx, dword ptr [ebp]
push ecx
push ebx
call near ptr sub_7dec70
push offset aZeroLengthKeyw
push ebx
mov dword ptr [ebp], edi
call near ptr sub_7d3510
add esp, 010h
mov eax, edi
pop edi
pop ebp
pop ebx
pop ecx
ret
loc_7dcc04:
cmp edi, 04Fh
jbe short loc_7dcc26
push offset aKeywordLengthM
push ebx
call near ptr sub_7d3510
add esp, 8
mov dword ptr [ebp + 013Ch], 0
mov edi, 04Fh
loc_7dcc26:
mov eax, edi
pop edi
pop ebp
pop ebx
pop ecx
ret
loc_7dcc2d:
mov edx, dword ptr [esp + 014h]
push offset aZeroLengthKe_0
push edx
call near ptr sub_7d3510
add esp, 8
xor eax, eax
pop edi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
