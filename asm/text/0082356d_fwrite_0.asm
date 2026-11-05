.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __flsbuf:near
extern __flush:near
extern sub_8266f0:near
extern sub_82b867:near
public _fwrite_0
public loc_823591
public loc_8235a5
public loc_8235ac
public loc_8235c6
public loc_8235e0
public loc_8235f4
public loc_823605
public loc_823622
public loc_823627
public loc_823650
public loc_82365b
public loc_82365c
public loc_823660
public loc_823662
public loc_82366b
.text segment byte public use32 'CODE'
_fwrite_0:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
push ebx
push edi
mov edi, dword ptr [ebp + 0Ch]
imul edi, dword ptr [ebp + 010h]
test edi, edi
mov dword ptr [ebp + 8], eax
mov dword ptr [ebp - 8], edi
mov ebx, edi
jne short loc_823591
xor eax, eax
jmp near ptr loc_82365c
loc_823591:
push esi
mov esi, dword ptr [ebp + 014h]
test word ptr [esi + 0Ch], 010Ch
je short loc_8235a5
mov eax, dword ptr [esi + 018h]
mov dword ptr [ebp - 4], eax
jmp short loc_8235ac
loc_8235a5:
mov dword ptr [ebp - 4], 01000h
loc_8235ac:
mov ecx, dword ptr [esi + 0Ch]
and ecx, 0108h
je short loc_8235e0
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_8235e0
cmp ebx, eax
mov edi, ebx
jb short loc_8235c6
mov edi, eax
loc_8235c6:
push edi
push dword ptr [ebp + 8]
push dword ptr [esi]
call near ptr sub_8266f0
sub dword ptr [esi + 4], edi
add dword ptr [esi], edi
add esp, 0Ch
sub ebx, edi
add dword ptr [ebp + 8], edi
jmp short loc_823622
loc_8235e0:
cmp ebx, dword ptr [ebp - 4]
jb short loc_823627
test ecx, ecx
je short loc_8235f4
push esi
call near ptr __flush
test eax, eax
pop ecx
jne short loc_823660
loc_8235f4:
cmp dword ptr [ebp - 4], 0
mov edi, ebx
je short loc_823605
xor edx, edx
mov eax, ebx
div dword ptr [ebp - 4]
sub edi, edx
loc_823605:
push edi
push dword ptr [ebp + 8]
push dword ptr [esi + 010h]
call near ptr sub_82b867
add esp, 0Ch
cmp eax, -1
je short loc_82366b
add dword ptr [ebp + 8], eax
sub ebx, eax
cmp eax, edi
jb short loc_82366b
loc_823622:
mov edi, dword ptr [ebp - 8]
jmp short loc_823650
loc_823627:
mov eax, dword ptr [ebp + 8]
movsx eax, byte ptr [eax]
push esi
push eax
call near ptr __flsbuf
cmp eax, -1
pop ecx
pop ecx
je short loc_823660
inc dword ptr [ebp + 8]
mov eax, dword ptr [esi + 018h]
dec ebx
test eax, eax
mov dword ptr [ebp - 4], eax
jg short loc_823650
mov dword ptr [ebp - 4], 1
loc_823650:
test ebx, ebx
jne near ptr loc_8235ac
mov eax, dword ptr [ebp + 010h]
loc_82365b:
pop esi
loc_82365c:
pop edi
pop ebx
leave
ret
loc_823660:
mov eax, edi
loc_823662:
sub eax, ebx
xor edx, edx
div dword ptr [ebp + 0Ch]
jmp short loc_82365b
loc_82366b:
or dword ptr [esi + 0Ch], 020h
mov eax, dword ptr [ebp - 8]
jmp short loc_823662
.text ends
end
