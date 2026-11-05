.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_80ad90:near
extern sub_80aed0:near
extern unk_8e26e0:byte
extern unk_c9a730:byte
public _RwPalQuantAddImage
public loc_80aad4
public loc_80aae5
public loc_80ab61
public loc_80abbb
public loc_80abd5
public loc_80abfd
public loc_80ac22
public loc_80ac2e
public loc_80ac41
public loc_80accc
public loc_80ad26
public loc_80ad40
public loc_80ad6f
public loc_80ad88
.text segment byte public use32 'CODE'
_RwPalQuantAddImage:
sub esp, 01Ch
mov edx, dword ptr [esp + 024h]
push ebx
push ebp
push esi
mov eax, dword ptr [edx + 010h]
mov ecx, dword ptr [edx + 018h]
mov esi, dword ptr [edx + 014h]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [edx + 0Ch]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [edx + 8]
cmp eax, 4
push edi
mov dword ptr [esp + 014h], esi
je near ptr loc_80ac22
cmp eax, 8
je near ptr loc_80ac22
cmp eax, 020h
jne near ptr loc_80ad88
test ecx, ecx
je near ptr loc_80ad88
add esi, 2
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 018h], esi
loc_80aad4:
mov eax, dword ptr [edx + 4]
test eax, eax
je near ptr loc_80abfd
mov ebp, esi
mov dword ptr [esp + 014h], eax
loc_80aae5:
mov edx, dword ptr ds:[unk_8e26e0]
mov eax, 8
xor ecx, ecx
sub eax, edx
mov cl, byte ptr [ebp - 2]
and eax, 0FFh
mov esi, ecx
mov cl, al
shr esi, cl
xor ecx, ecx
mov dword ptr [esp + 010h], edx
mov cl, byte ptr [ebp - 1]
mov edi, ecx
mov cl, al
shr edi, cl
mov esi, dword ptr [esi*4 + unk_c9a730]
xor ecx, ecx
mov cl, byte ptr [ebp]
add esi, esi
mov ebx, dword ptr [edi*4 + unk_c9a730]
mov edi, ecx
mov cl, al
or esi, ebx
shr edi, cl
xor ecx, ecx
add esi, esi
mov cl, byte ptr [ebp + 1]
mov ebx, dword ptr [edi*4 + unk_c9a730]
mov edi, ecx
mov cl, al
mov eax, dword ptr [esp + 030h]
shr edi, cl
or esi, ebx
add esi, esi
mov ebx, dword ptr [edi*4 + unk_c9a730]
or esi, ebx
mov ebx, dword ptr [eax + 04000h]
test edx, edx
jne short loc_80ab61
mov eax, ebx
jmp short loc_80abd5
loc_80ab61:
mov edx, esi
and edx, 0Fh
mov ecx, dword ptr [ebx + edx*4 + 01Ch]
lea ebx, [ebx + edx*4 + 01Ch]
test ecx, ecx
jne short loc_80abbb
mov eax, dword ptr [eax + 04004h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov edx, eax
mov ecx, 010h
xor eax, eax
mov dword ptr [ebx], edx
lea edi, [edx + 01Ch]
add esp, 8
rep stosd
cmp dword ptr [esp + 010h], 1
jne short loc_80abbb
xor eax, eax
mov byte ptr [edx + 018h], 0
mov dword ptr [edx], eax
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], eax
mov dword ptr [edx + 010h], eax
mov dword ptr [edx + 014h], eax
loc_80abbb:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esp + 030h]
dec edx
shr esi, 4
push edx
push esi
push eax
push ecx
call near ptr sub_80aed0
add esp, 010h
loc_80abd5:
mov edx, dword ptr [esp + 038h]
lea ecx, [ebp - 2]
push edx
push ecx
push eax
call near ptr sub_80ad90
mov eax, dword ptr [esp + 020h]
add esp, 0Ch
add ebp, 4
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_80aae5
mov edx, dword ptr [esp + 034h]
loc_80abfd:
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
add esi, ecx
dec eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_80aad4
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_80ac22:
test ecx, ecx
je near ptr loc_80ad88
mov dword ptr [esp + 024h], ecx
loc_80ac2e:
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 010h], esi
test eax, eax
je near ptr loc_80ad6f
mov dword ptr [esp + 018h], eax
loc_80ac41:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 028h]
xor eax, eax
mov al, byte ptr [ecx]
xor ecx, ecx
mov cl, byte ptr [edx + eax*4]
lea ebp, [edx + eax*4]
mov edx, dword ptr ds:[unk_8e26e0]
mov eax, 8
mov esi, ecx
sub eax, edx
mov dword ptr [esp + 01Ch], edx
and eax, 0FFh
mov cl, al
shr esi, cl
xor ecx, ecx
mov cl, byte ptr [ebp + 1]
mov edi, ecx
mov cl, al
shr edi, cl
mov esi, dword ptr [esi*4 + unk_c9a730]
xor ecx, ecx
mov cl, byte ptr [ebp + 2]
add esi, esi
mov ebx, dword ptr [edi*4 + unk_c9a730]
mov edi, ecx
mov cl, al
or esi, ebx
shr edi, cl
xor ecx, ecx
add esi, esi
mov cl, byte ptr [ebp + 3]
mov ebx, dword ptr [edi*4 + unk_c9a730]
mov edi, ecx
mov cl, al
mov eax, dword ptr [esp + 030h]
shr edi, cl
or esi, ebx
add esi, esi
mov ebx, dword ptr [edi*4 + unk_c9a730]
or esi, ebx
mov ebx, dword ptr [eax + 04000h]
test edx, edx
jne short loc_80accc
mov eax, ebx
jmp short loc_80ad40
loc_80accc:
mov edx, esi
and edx, 0Fh
mov ecx, dword ptr [ebx + edx*4 + 01Ch]
lea ebx, [ebx + edx*4 + 01Ch]
test ecx, ecx
jne short loc_80ad26
mov eax, dword ptr [eax + 04004h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov edx, eax
mov ecx, 010h
xor eax, eax
mov dword ptr [ebx], edx
lea edi, [edx + 01Ch]
add esp, 8
rep stosd
cmp dword ptr [esp + 01Ch], 1
jne short loc_80ad26
xor eax, eax
mov byte ptr [edx + 018h], 0
mov dword ptr [edx], eax
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], eax
mov dword ptr [edx + 010h], eax
mov dword ptr [edx + 014h], eax
loc_80ad26:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esp + 030h]
dec edx
shr esi, 4
push edx
push esi
push eax
push ecx
call near ptr sub_80aed0
add esp, 010h
loc_80ad40:
mov edx, dword ptr [esp + 038h]
push edx
push ebp
push eax
call near ptr sub_80ad90
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 024h]
add esp, 0Ch
inc ecx
dec eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 018h], eax
jne near ptr loc_80ac41
mov edx, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 014h]
loc_80ad6f:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
add esi, ecx
dec eax
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 024h], eax
jne near ptr loc_80ac2e
loc_80ad88:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
.text ends
end
