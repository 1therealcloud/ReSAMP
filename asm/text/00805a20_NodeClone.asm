.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __NodeClone
public loc_805a3e
public loc_805a43
public loc_805a93
public loc_805ab7
public loc_805af6
public loc_805b2a
public loc_805b5d
public loc_805b81
public loc_805bc6
public loc_805bf3
public loc_805c22
public loc_805c7d
public loc_805ca4
public loc_805ccd
public loc_805cdd
.text segment byte public use32 'CODE'
__NodeClone:
mov eax, dword ptr [esp + 4]
sub esp, 014h
push ebx
mov ebx, dword ptr [eax]
mov eax, dword ptr [esp + 020h]
push ebp
push esi
push edi
test eax, eax
mov eax, dword ptr [ebx + 020h]
jne short loc_805a3e
mov dword ptr [esp + 010h], eax
jmp short loc_805a43
loc_805a3e:
inc eax
mov dword ptr [esp + 010h], eax
loc_805a43:
mov edi, dword ptr [ebx]
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [eax + eax*2]
lea eax, [eax*4 + 3]
mov esi, eax
xor eax, eax
lea ebp, [ecx*4 + 3]
or ecx, 0FFFFFFFFh
and esi, 0FFFFFFFCh
mov dword ptr [esp + 018h], ebp
repne scasb
lea eax, [edx + edx*2]
and ebp, 0FFFFFFFCh
not ecx
lea eax, [eax*4 + 3]
add ecx, 3
and al, 0FCh
and ecx, 0FFFFFFFCh
add eax, esi
add eax, ecx
test edx, edx
lea edi, [eax + ebp*1 + 040h]
mov dword ptr [esp + 014h], edi
jbe short loc_805ab7
mov ebp, dword ptr [ebx + 030h]
loc_805a93:
mov edi, dword ptr [ebp]
or ecx, 0FFFFFFFFh
xor eax, eax
add ebp, 0Ch
repne scasb
mov edi, dword ptr [esp + 014h]
not ecx
add ecx, 3
and ecx, 0FFFFFFFCh
add ecx, esi
add edi, ecx
dec edx
mov dword ptr [esp + 014h], edi
jne short loc_805a93
loc_805ab7:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030409h
push edi
call dword ptr [ecx + 0134h]
mov edx, eax
add esp, 8
test edx, edx
je near ptr loc_805cdd
mov ebp, edx
add edx, 040h
or ecx, 0FFFFFFFFh
xor eax, eax
mov dword ptr [ebp], edx
mov esi, dword ptr [ebx]
mov edi, esi
repne scasb
mov edi, dword ptr [ebp]
not ecx
add ecx, 3
and ecx, 0FFFFFFFCh
add edx, ecx
loc_805af6:
mov al, byte ptr [esi]
inc esi
mov byte ptr [edi], al
inc edi
test al, al
jne short loc_805af6
mov eax, dword ptr [esp + 010h]
lea esi, [ebx + 4]
lea edi, [ebp + 4]
mov ecx, 7
rep movsd
mov dword ptr [ebp + 020h], eax
mov eax, dword ptr [esp + 018h]
and al, 0FCh
mov dword ptr [ebp + 024h], edx
add edx, eax
mov eax, dword ptr [ebx + 020h]
xor ecx, ecx
test eax, eax
jbe short loc_805b5d
xor eax, eax
loc_805b2a:
mov esi, dword ptr [ebx + 024h]
mov edi, dword ptr [ebp + 024h]
inc ecx
mov esi, dword ptr [eax + esi*1 + 4]
mov dword ptr [eax + edi*1 + 4], esi
mov esi, dword ptr [ebx + 024h]
mov edi, dword ptr [ebp + 024h]
mov esi, dword ptr [eax + esi*1]
mov dword ptr [eax + edi*1], esi
mov esi, dword ptr [ebx + 024h]
mov edi, dword ptr [ebp + 024h]
mov esi, dword ptr [eax + esi*1 + 8]
mov dword ptr [eax + edi*1 + 8], esi
mov esi, dword ptr [ebx + 020h]
add eax, 0Ch
cmp ecx, esi
jb short loc_805b2a
loc_805b5d:
mov eax, dword ptr [esp + 02Ch]
xor esi, esi
cmp eax, esi
je short loc_805b81
mov edi, dword ptr [ebp + 024h]
lea ecx, [ecx + ecx*2]
shl ecx, 2
mov dword ptr [ecx + edi*1 + 4], esi
mov edi, dword ptr [ebp + 024h]
mov dword ptr [ecx + edi*1], eax
mov eax, dword ptr [ebp + 024h]
mov dword ptr [ecx + eax*1 + 8], esi
loc_805b81:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ebp + 028h], edx
mov esi, dword ptr [ebx + 028h]
mov edi, dword ptr [ebp + 028h]
lea eax, [ecx*4 + 3]
mov ecx, dword ptr [ebx + 020h]
and al, 0FCh
shl ecx, 2
mov dword ptr [esp + 01Ch], eax
add edx, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 02Ch]
and ecx, 3
rep movsb
xor ecx, ecx
cmp eax, ecx
je short loc_805bc6
mov eax, dword ptr [ebp + 028h]
mov esi, dword ptr [esp + 010h]
mov dword ptr [eax + esi*4 - 4], ecx
loc_805bc6:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [ebp + 030h], edx
mov dword ptr [ebp + 02Ch], eax
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [esp + 018h], ecx
lea esi, [eax + eax*2]
lea esi, [esi*4 + 3]
and esi, 0FFFFFFFCh
add edx, esi
cmp eax, ecx
mov dword ptr [esp + 014h], edx
jbe near ptr loc_805ca4
xor edx, edx
loc_805bf3:
mov ecx, dword ptr [ebp + 030h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + ecx*1], eax
mov ecx, dword ptr [ebx + 030h]
xor eax, eax
mov esi, dword ptr [edx + ecx*1]
or ecx, 0FFFFFFFFh
mov edi, esi
repne scasb
not ecx
dec ecx
mov eax, ecx
mov ecx, dword ptr [esp + 014h]
add eax, 4
and al, 0FCh
add ecx, eax
mov eax, dword ptr [ebp + 030h]
mov edi, dword ptr [edx + eax*1]
loc_805c22:
mov al, byte ptr [esi]
inc esi
mov byte ptr [edi], al
inc edi
test al, al
jne short loc_805c22
mov eax, dword ptr [ebp + 030h]
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [edx + eax*1 + 4], ecx
mov eax, dword ptr [ebx + 030h]
add ecx, edi
mov esi, dword ptr [edx + eax*1 + 4]
mov eax, dword ptr [ebp + 030h]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [ebx + 020h]
mov edi, dword ptr [edx + eax*1 + 4]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 02Ch]
and ecx, 3
test eax, eax
rep movsb
je short loc_805c7d
mov eax, dword ptr [ebp + 030h]
mov ecx, dword ptr [ebx + 030h]
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [edx + eax*1 + 4]
mov ecx, dword ptr [edx + ecx*1 + 8]
mov dword ptr [eax + esi*4 - 4], ecx
loc_805c7d:
mov eax, dword ptr [ebx + 030h]
mov ecx, dword ptr [ebp + 030h]
mov eax, dword ptr [edx + eax*1 + 8]
mov dword ptr [edx + ecx*1 + 8], eax
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [ebx + 02Ch]
inc eax
add edx, 0Ch
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jb near ptr loc_805bf3
xor ecx, ecx
loc_805ca4:
mov edx, dword ptr [ebx + 034h]
mov dword ptr [ebp + 038h], 1
mov dword ptr [ebp + 034h], edx
mov dword ptr [ebp + 03Ch], ecx
cmp dword ptr [ebx + 03Ch], ecx
jne short loc_805ccd
cmp dword ptr [ebx + 038h], ecx
je short loc_805ccd
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
add esp, 4
loc_805ccd:
mov ecx, dword ptr [esp + 028h]
pop edi
mov eax, ebp
pop esi
mov dword ptr [ecx], ebp
pop ebp
pop ebx
add esp, 014h
ret
loc_805cdd:
push edi
push 080000013h
mov dword ptr [esp + 024h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end
