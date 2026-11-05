.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64ae90:near
extern unk_86f0dc:byte
public CTask_86ECE4__m1C
public loc_64d921
public loc_64d927
public loc_64d93a
public loc_64d962
public loc_64d972
public loc_64d980
public loc_64d990
public loc_64d999
public loc_64d99a
.text segment byte public use32 'CODE'
CTask_86ECE4__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64d921
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_64d927
loc_64d921:
mov al, 1
pop esi
ret 4
loc_64d927:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64d93a
mov eax, dword ptr [esp + 8]
push eax
mov ecx, esi
call near ptr sub_64ae90
loc_64d93a:
mov edx, dword ptr [esi + 010h]
mov cl, byte ptr [edx + 0614h]
test cl, 8
jne short loc_64d99a
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_64d99a
push edi
mov di, word ptr [esi + 02Ch]
cmp di, 015Fh
je short loc_64d962
cmp di, 0160h
jne short loc_64d972
loc_64d962:
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[unk_86f0dc]
fnstsw ax
test ah, 041h
je short loc_64d990
loc_64d972:
cmp di, 0161h
je short loc_64d980
cmp di, 0162h
jne short loc_64d999
loc_64d980:
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[unk_86f0dc]
fnstsw ax
test ah, 041h
jne short loc_64d999
loc_64d990:
or cl, 8
mov byte ptr [edx + 0614h], cl
loc_64d999:
pop edi
loc_64d99a:
xor al, al
pop esi
ret 4
.text ends
end
