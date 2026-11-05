.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInvalidDistanc:byte
extern aInvalidLiteral:byte
extern unk_8e21b8:byte
public sub_7eb260
public loc_7eb295
public loc_7eb29e
public loc_7eb2bc
public loc_7eb2c1
public loc_7eb2e0
public loc_7eb2f6
public loc_7eb32b
public loc_7eb34b
public loc_7eb36d
public loc_7eb38b
public loc_7eb3aa
public loc_7eb3b4
public loc_7eb3e6
public loc_7eb3ed
public loc_7eb40b
public loc_7eb45f
public loc_7eb47c
public loc_7eb48c
public loc_7eb4aa
public loc_7eb4b6
public loc_7eb4c6
public loc_7eb501
public loc_7eb51a
public loc_7eb558
public loc_7eb55f
public loc_7eb573
.text segment byte public use32 'CODE'
sub_7eb260:
sub esp, 014h
mov ecx, dword ptr [esp + 028h]
push ebx
push ebp
push esi
mov ebx, dword ptr [ecx + 034h]
mov esi, dword ptr [ecx + 030h]
mov edx, dword ptr [ecx + 020h]
push edi
mov edi, dword ptr [esp + 03Ch]
cmp ebx, esi
mov dword ptr [esp + 014h], ebx
mov eax, dword ptr [edi + 4]
mov ebp, dword ptr [edi]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 01Ch]
jae short loc_7eb295
sub esi, ebx
dec esi
mov dword ptr [esp + 018h], esi
jmp short loc_7eb29e
loc_7eb295:
mov ecx, dword ptr [ecx + 02Ch]
sub ecx, ebx
mov dword ptr [esp + 018h], ecx
loc_7eb29e:
mov ecx, dword ptr [esp + 028h]
mov ecx, dword ptr [ecx*4 + unk_8e21b8]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [ecx*4 + unk_8e21b8]
mov dword ptr [esp + 020h], ecx
loc_7eb2bc:
cmp eax, 014h
jae short loc_7eb2e0
loc_7eb2c1:
mov ecx, dword ptr [esp + 010h]
dec ecx
mov dword ptr [esp + 010h], ecx
xor ecx, ecx
mov cl, byte ptr [ebp]
mov esi, ecx
mov ecx, eax
shl esi, cl
add eax, 8
or edx, esi
inc ebp
cmp eax, 014h
jb short loc_7eb2c1
loc_7eb2e0:
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 030h]
and ecx, edx
xor ebx, ebx
mov bl, byte ptr [esi + ecx*8]
lea esi, [esi + ecx*8]
test ebx, ebx
je short loc_7eb32b
loc_7eb2f6:
xor ecx, ecx
mov cl, byte ptr [esi + 1]
shr edx, cl
sub eax, ecx
mov dword ptr [esp + 02Ch], ecx
test bl, 010h
jne short loc_7eb36d
test bl, 040h
jne near ptr loc_7eb501
mov ecx, dword ptr [ebx*4 + unk_8e21b8]
mov ebx, dword ptr [esi + 4]
and ecx, edx
add ecx, ebx
xor ebx, ebx
mov bl, byte ptr [esi + ecx*8]
lea esi, [esi + ecx*8]
test ebx, ebx
jne short loc_7eb2f6
loc_7eb32b:
xor ecx, ecx
mov cl, byte ptr [esi + 1]
sub eax, ecx
shr edx, cl
mov cl, byte ptr [esi + 4]
mov esi, dword ptr [esp + 014h]
mov byte ptr [esi], cl
mov ecx, dword ptr [esp + 018h]
inc esi
dec ecx
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 018h], ecx
loc_7eb34b:
mov ecx, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 010h]
cmp ecx, 0102h
jb near ptr loc_7eb4b6
cmp ebx, 0Ah
jae near ptr loc_7eb2bc
jmp near ptr loc_7eb4b6
loc_7eb36d:
and ebx, 0Fh
sub eax, ebx
mov ecx, dword ptr [ebx*4 + unk_8e21b8]
and ecx, edx
add ecx, dword ptr [esi + 4]
mov dword ptr [esp + 028h], ecx
mov ecx, ebx
shr edx, cl
cmp eax, 0Fh
jae short loc_7eb3aa
loc_7eb38b:
mov ecx, dword ptr [esp + 010h]
dec ecx
mov dword ptr [esp + 010h], ecx
xor ecx, ecx
mov cl, byte ptr [ebp]
mov esi, ecx
mov ecx, eax
shl esi, cl
add eax, 8
or edx, esi
inc ebp
cmp eax, 0Fh
jb short loc_7eb38b
loc_7eb3aa:
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 034h]
and ecx, edx
loc_7eb3b4:
lea esi, [esi + ecx*8]
xor ecx, ecx
xor ebx, ebx
mov cl, byte ptr [esi + 1]
mov bl, byte ptr [esi]
shr edx, cl
sub eax, ecx
mov dword ptr [esp + 02Ch], ecx
test bl, 010h
jne short loc_7eb3e6
test bl, 040h
jne near ptr loc_7eb4aa
mov ecx, dword ptr [ebx*4 + unk_8e21b8]
mov ebx, dword ptr [esi + 4]
and ecx, edx
add ecx, ebx
jmp short loc_7eb3b4
loc_7eb3e6:
and ebx, 0Fh
cmp eax, ebx
jae short loc_7eb40b
loc_7eb3ed:
mov edi, dword ptr [esp + 010h]
xor ecx, ecx
mov cl, byte ptr [ebp]
dec edi
mov dword ptr [esp + 010h], edi
mov edi, ecx
mov ecx, eax
add eax, 8
shl edi, cl
or edx, edi
inc ebp
cmp eax, ebx
jb short loc_7eb3ed
loc_7eb40b:
mov edi, dword ptr [ebx*4 + unk_8e21b8]
mov ecx, dword ptr [esi + 4]
mov esi, dword ptr [esp + 018h]
and edi, edx
add edi, ecx
mov ecx, ebx
shr edx, cl
mov ecx, dword ptr [esp + 028h]
sub eax, ebx
sub esi, ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 018h], esi
mov esi, dword ptr [ecx + 028h]
mov ecx, dword ptr [esp + 014h]
mov ebx, ecx
sub ebx, esi
cmp ebx, edi
jb short loc_7eb45f
mov esi, ecx
sub esi, edi
mov edi, dword ptr [esp + 028h]
inc ecx
mov bl, byte ptr [esi]
inc esi
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [esi]
inc esi
mov byte ptr [ecx - 1], bl
sub edi, 2
mov dword ptr [esp + 028h], edi
jmp short loc_7eb48c
loc_7eb45f:
sub esi, ecx
mov ebx, dword ptr [esp + 028h]
add esi, edi
mov edi, esi
mov esi, dword ptr [esp + 038h]
mov esi, dword ptr [esi + 02Ch]
sub esi, edi
cmp ebx, edi
jbe short loc_7eb48c
sub ebx, edi
mov dword ptr [esp + 028h], ebx
loc_7eb47c:
mov bl, byte ptr [esi]
mov byte ptr [ecx], bl
inc ecx
inc esi
dec edi
jne short loc_7eb47c
mov esi, dword ptr [esp + 038h]
mov esi, dword ptr [esi + 028h]
loc_7eb48c:
mov bl, byte ptr [esi]
mov edi, dword ptr [esp + 028h]
mov byte ptr [ecx], bl
inc ecx
inc esi
dec edi
mov dword ptr [esp + 028h], edi
jne short loc_7eb48c
mov edi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 014h], ecx
jmp near ptr loc_7eb34b
loc_7eb4aa:
mov dword ptr [edi + 018h], offset aInvalidDistanc
jmp near ptr loc_7eb55f
loc_7eb4b6:
mov ecx, dword ptr [edi + 4]
mov esi, eax
sub ecx, ebx
shr esi, 3
cmp esi, ecx
jae short loc_7eb4c6
mov ecx, esi
loc_7eb4c6:
mov esi, dword ptr [esp + 038h]
sub ebp, ecx
mov dword ptr [esi + 020h], edx
lea edx, [ecx*8]
sub eax, edx
add ecx, ebx
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi]
mov eax, ebp
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edi + 8]
sub eax, edx
add ecx, eax
mov dword ptr [edi], ebp
mov dword ptr [edi + 8], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 034h], ecx
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 014h
ret
loc_7eb501:
test bl, 020h
je short loc_7eb558
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [esp + 010h]
mov esi, eax
sub ecx, ebx
shr esi, 3
cmp esi, ecx
jae short loc_7eb51a
mov ecx, esi
loc_7eb51a:
mov esi, dword ptr [esp + 038h]
sub ebp, ecx
mov dword ptr [esi + 020h], edx
lea edx, [ecx*8]
sub eax, edx
add ecx, ebx
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi]
mov eax, ebp
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edi + 8]
sub eax, edx
add ecx, eax
mov dword ptr [edi], ebp
mov dword ptr [edi + 8], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 034h], ecx
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 014h
ret
loc_7eb558:
mov dword ptr [edi + 018h], offset aInvalidLiteral
loc_7eb55f:
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [esp + 010h]
mov esi, eax
sub ecx, ebx
shr esi, 3
cmp esi, ecx
jae short loc_7eb573
mov ecx, esi
loc_7eb573:
mov esi, dword ptr [esp + 038h]
sub ebp, ecx
mov dword ptr [esi + 020h], edx
lea edx, [ecx*8]
sub eax, edx
add ecx, ebx
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi]
mov eax, ebp
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edi + 8]
sub eax, edx
add ecx, eax
mov dword ptr [edi], ebp
mov dword ptr [edi + 8], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 034h], ecx
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFDh
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
