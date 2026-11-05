.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7cb828:near
extern sub_7cb8b0:near
extern sub_7cb929:near
public sub_7cb6a0
public loc_7cb6e6
public loc_7cb72b
public loc_7cb776
public loc_7cb7c1
public loc_7cb808
public loc_7cb809
.text segment byte public use32 'CODE'
sub_7cb6a0:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
push edi
push ecx
mov ecx, dword ptr [ebp + 8]
push edi
mov edi, 010h
imul edi, ecx
sub edi, 010h
add edi, dword ptr [ebp + 0Ch]
push esi
mov esi, 4
imul esi, ecx
sub esi, 4
add esi, dword ptr [ebp + 010h]
push eax
push ebx
push edx
mov eax, dword ptr [ebp + 028h]
imul eax, ecx
sub eax, dword ptr [ebp + 028h]
mov dword ptr [ebp - 4], eax
mov edx, 0Ch
imul edx, ecx
sub edx, 0Ch
add edx, dword ptr [ebp + 01Ch]
loc_7cb6e6:
push edi
cmp dword ptr [edi], 0
jle near ptr loc_7cb809
mov ebx, dword ptr [esi]
and ebx, 0FFh
shl ebx, 6
add ebx, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp - 4]
add eax, dword ptr [ebp + 018h]
push esi
mov esi, 0FFFFFFFFh
call near ptr sub_7cb828
mov eax, dword ptr [ebp + 020h]
cmp eax, 0
je short loc_7cb72b
add eax, dword ptr [ebp - 4]
sub edx, dword ptr [ebp + 01Ch]
add edx, dword ptr [ebp + 024h]
call near ptr sub_7cb8b0
sub edx, dword ptr [ebp + 024h]
add edx, dword ptr [ebp + 01Ch]
loc_7cb72b:
pop esi
add edi, 4
cmp dword ptr [edi], 0
jle near ptr loc_7cb809
mov ebx, dword ptr [esi]
shr ebx, 8
and ebx, 0FFh
shl ebx, 6
add ebx, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp - 4]
add eax, dword ptr [ebp + 018h]
push esi
mov esi, 0
call near ptr sub_7cb828
mov eax, dword ptr [ebp + 020h]
cmp eax, 0
je short loc_7cb776
add eax, dword ptr [ebp - 4]
sub edx, dword ptr [ebp + 01Ch]
add edx, dword ptr [ebp + 024h]
call near ptr sub_7cb8b0
sub edx, dword ptr [ebp + 024h]
add edx, dword ptr [ebp + 01Ch]
loc_7cb776:
pop esi
add edi, 4
cmp dword ptr [edi], 0
jle near ptr loc_7cb809
mov ebx, dword ptr [esi]
shr ebx, 010h
and ebx, 0FFh
shl ebx, 6
add ebx, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp - 4]
add eax, dword ptr [ebp + 018h]
push esi
mov esi, 0
call near ptr sub_7cb828
mov eax, dword ptr [ebp + 020h]
cmp eax, 0
je short loc_7cb7c1
add eax, dword ptr [ebp - 4]
sub edx, dword ptr [ebp + 01Ch]
add edx, dword ptr [ebp + 024h]
call near ptr sub_7cb8b0
sub edx, dword ptr [ebp + 024h]
add edx, dword ptr [ebp + 01Ch]
loc_7cb7c1:
pop esi
add edi, 4
cmp dword ptr [edi], 0
jle short loc_7cb809
mov ebx, dword ptr [esi]
shr ebx, 018h
and ebx, 0FFh
shl ebx, 6
add ebx, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp - 4]
add eax, dword ptr [ebp + 018h]
push esi
mov esi, 0
call near ptr sub_7cb828
mov eax, dword ptr [ebp + 020h]
cmp eax, 0
je short loc_7cb808
add eax, dword ptr [ebp - 4]
sub edx, dword ptr [ebp + 01Ch]
add edx, dword ptr [ebp + 024h]
call near ptr sub_7cb8b0
sub edx, dword ptr [ebp + 024h]
add edx, dword ptr [ebp + 01Ch]
loc_7cb808:
pop esi
loc_7cb809:
pop edi
mov eax, dword ptr [ebp - 4]
sub edx, 0Ch
sub eax, dword ptr [ebp + 028h]
mov dword ptr [ebp - 4], eax
sub edi, 010h
sub esi, 4
dec ecx
jne near ptr loc_7cb6e6
jmp near ptr sub_7cb929
.text ends
end
