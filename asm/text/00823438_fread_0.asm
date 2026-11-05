.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __filbuf:near
extern __read:near
extern sub_8266f0:near
public _fread_0
public loc_82345c
public loc_823470
public loc_823479
public loc_82347c
public loc_823493
public loc_8234ae
public loc_8234c4
public loc_8234e1
public loc_8234f9
public loc_823506
public loc_823507
public loc_82350b
public loc_82350f
public loc_82351b
.text segment byte public use32 'CODE'
_fread_0:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 0Ch]
imul edi, dword ptr [ebp + 010h]
test edi, edi
mov ecx, edi
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp + 8], ecx
jne short loc_82345c
xor eax, eax
jmp near ptr loc_823507
loc_82345c:
push esi
mov esi, dword ptr [ebp + 014h]
test word ptr [esi + 0Ch], 010Ch
je short loc_823470
mov eax, dword ptr [esi + 018h]
mov dword ptr [ebp - 4], eax
jmp short loc_82347c
loc_823470:
mov dword ptr [ebp - 4], 01000h
jmp short loc_82347c
loc_823479:
mov ecx, dword ptr [ebp + 8]
loc_82347c:
test word ptr [esi + 0Ch], 010Ch
je short loc_8234ae
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_8234ae
cmp ecx, eax
mov edi, ecx
jb short loc_823493
mov edi, eax
loc_823493:
push edi
push dword ptr [esi]
push ebx
call near ptr sub_8266f0
sub dword ptr [ebp + 8], edi
sub dword ptr [esi + 4], edi
add dword ptr [esi], edi
add esp, 0Ch
add ebx, edi
mov edi, dword ptr [ebp - 8]
jmp short loc_8234f9
loc_8234ae:
cmp ecx, dword ptr [ebp - 4]
jb short loc_8234e1
cmp dword ptr [ebp - 4], 0
mov eax, ecx
je short loc_8234c4
xor edx, edx
div dword ptr [ebp - 4]
mov eax, ecx
sub eax, edx
loc_8234c4:
push eax
push ebx
push dword ptr [esi + 010h]
call near ptr __read
add esp, 0Ch
test eax, eax
je short loc_82350b
cmp eax, -1
je short loc_82351b
sub dword ptr [ebp + 8], eax
add ebx, eax
jmp short loc_8234f9
loc_8234e1:
push esi
call near ptr __filbuf
cmp eax, -1
pop ecx
je short loc_82350f
mov byte ptr [ebx], al
mov eax, dword ptr [esi + 018h]
inc ebx
dec dword ptr [ebp + 8]
mov dword ptr [ebp - 4], eax
loc_8234f9:
cmp dword ptr [ebp + 8], 0
jne near ptr loc_823479
mov eax, dword ptr [ebp + 010h]
loc_823506:
pop esi
loc_823507:
pop edi
pop ebx
leave
ret
loc_82350b:
or dword ptr [esi + 0Ch], 010h
loc_82350f:
mov eax, edi
sub eax, dword ptr [ebp + 8]
xor edx, edx
div dword ptr [ebp + 0Ch]
jmp short loc_823506
loc_82351b:
or dword ptr [esi + 0Ch], 020h
jmp short loc_82350f
.text ends
end
