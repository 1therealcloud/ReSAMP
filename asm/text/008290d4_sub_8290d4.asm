.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __allmul:near
extern __chkstk:near
extern __inc:near
extern __try:near
extern _free:near
extern _isdigit:near
extern _isspace:near
extern _isxdigit:near
extern _malloc:near
extern _mbtowc:near
extern _memset:near
extern _ungetc:near
extern sub_82aad4:near
extern sub_8338f9:near
extern unk_8884d8:byte
extern unk_8e30f8:byte
extern unk_8e31bc:byte
extern unk_8e3780:byte
extern unk_8e37d0:byte
extern unk_8e37d4:byte
public sub_8290d4
public loc_829102
public loc_829120
public loc_829148
public loc_82915e
public loc_82919b
public loc_8291bc
public loc_8291e4
public loc_829203
public loc_829214
public loc_82922f
public loc_829234
public loc_829243
public loc_829248
public loc_82924b
public loc_829250
public loc_829256
public loc_829280
public loc_829283
public loc_82929d
public loc_8292a1
public loc_8292bd
public loc_8292d8
public loc_8292db
public loc_8292ec
public loc_829338
public loc_82934a
public loc_82934d
public loc_829362
public loc_82937e
public loc_829383
public loc_82939a
public loc_82939d
public loc_8293ac
public loc_8293b5
public loc_8293d4
public loc_8293df
public loc_829407
public loc_829423
public loc_829431
public loc_829441
public loc_829468
public loc_82946d
public loc_82947c
public loc_82948c
public loc_82949b
public loc_8294a6
public loc_8294b7
public loc_8294ef
public loc_8294fd
public loc_829510
public loc_829536
public loc_829541
public loc_82954a
public loc_829562
public loc_82956c
public loc_829589
public loc_8295cd
public loc_8295e1
public loc_829602
public loc_82961b
public loc_82961f
public loc_829633
public loc_82964e
public loc_829652
public loc_829668
public loc_82966b
public loc_829685
public loc_829688
public loc_8296a0
public loc_8296b4
public loc_8296df
public loc_8296e4
public loc_829714
public loc_82974f
public loc_82977c
public loc_829781
public loc_829790
public loc_82979f
public loc_8297db
public loc_8297dd
public loc_8297e3
public loc_8297f4
public loc_8297fc
public loc_82981e
public loc_829822
public loc_829825
public loc_82982d
public loc_829833
public loc_829846
public loc_829877
public loc_82987f
public loc_829883
public loc_829891
public loc_829896
public loc_8298a5
public loc_8298b1
public loc_8298b4
public loc_8298c8
public loc_8298fc
public loc_829913
public loc_829944
public loc_829947
public loc_82996b
public loc_829979
public loc_82998a
public loc_829997
public loc_8299b9
public loc_8299c3
public loc_8299e8
public loc_8299f5
public loc_829a17
public loc_829a1a
public loc_829a3e
public loc_829a4c
public loc_829a5d
public loc_829a6a
public loc_829a73
public loc_829a7c
public loc_829a95
public loc_829aa8
public loc_829ab2
public loc_829ab5
public loc_829abd
public loc_829b0e
public loc_829b11
public loc_829b22
public loc_829b25
public loc_829b41
public loc_829b50
public loc_829b65
.text segment byte public use32 'CODE'
sub_8290d4:
push 01C8h
push offset unk_8884d8
call near ptr __try
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 01Ch], eax
xor eax, eax
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 028h], eax
and byte ptr [ebp - 029h], al
mov dword ptr [ebp - 030h], eax
mov dword ptr [ebp - 034h], eax
loc_829102:
mov eax, dword ptr [ebp + 0Ch]
mov al, byte ptr [eax]
test al, al
je near ptr loc_829b41
movzx eax, al
push eax
call near ptr _isspace
pop ecx
test eax, eax
je short loc_82915e
dec dword ptr [ebp - 030h]
loc_829120:
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp + 8]
call near ptr __inc
mov esi, eax
push esi
call near ptr _isspace
pop ecx
test eax, eax
jne short loc_829120
cmp esi, -1
je short loc_829148
push dword ptr [ebp + 8]
push esi
call near ptr _ungetc
pop ecx
pop ecx
loc_829148:
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
movzx eax, byte ptr [eax]
push eax
call near ptr _isspace
pop ecx
test eax, eax
jne short loc_829148
jmp short loc_829102
loc_82915e:
mov esi, dword ptr [ebp + 0Ch]
cmp byte ptr [esi], 025h
jne near ptr loc_829abd
xor edi, edi
mov dword ptr [ebp - 038h], edi
and byte ptr [ebp - 039h], 0
mov dword ptr [ebp - 040h], edi
mov dword ptr [ebp - 044h], edi
mov dword ptr [ebp - 048h], edi
and byte ptr [ebp - 049h], 0
and byte ptr [ebp - 04Ah], 0
and byte ptr [ebp - 04Bh], 0
and byte ptr [ebp - 04Ch], 0
and byte ptr [ebp - 04Dh], 0
and byte ptr [ebp - 04Eh], 0
mov byte ptr [ebp - 04Fh], 1
mov dword ptr [ebp - 054h], edi
loc_82919b:
inc esi
movzx ebx, byte ptr [esi]
movzx eax, bl
push eax
call near ptr _isdigit
pop ecx
test eax, eax
je short loc_8291bc
inc dword ptr [ebp - 044h]
lea eax, [edi + edi*4]
lea edi, [ebx + eax*2 - 030h]
jmp near ptr loc_829256
loc_8291bc:
cmp ebx, 04Eh
jg short loc_829234
je near ptr loc_829256
cmp ebx, 02Ah
je short loc_82922f
cmp ebx, 046h
je near ptr loc_829256
cmp ebx, 049h
je short loc_8291e4
cmp ebx, 04Ch
jne short loc_829243
inc byte ptr [ebp - 04Fh]
jmp short loc_829256
loc_8291e4:
mov cl, byte ptr [esi + 1]
cmp cl, 036h
jne short loc_829203
lea eax, [esi + 2]
cmp byte ptr [eax], 034h
jne short loc_829203
mov esi, eax
inc dword ptr [ebp - 054h]
and dword ptr [ebp - 05Ch], 0
and dword ptr [ebp - 058h], 0
jmp short loc_829256
loc_829203:
cmp cl, 033h
jne short loc_829214
lea eax, [esi + 2]
cmp byte ptr [eax], 032h
jne short loc_829214
mov esi, eax
jmp short loc_829256
loc_829214:
cmp cl, 064h
je short loc_829256
cmp cl, 069h
je short loc_829256
cmp cl, 06Fh
je short loc_829256
cmp cl, 078h
je short loc_829256
cmp cl, 058h
jne short loc_829243
jmp short loc_829256
loc_82922f:
inc byte ptr [ebp - 04Bh]
jmp short loc_829256
loc_829234:
cmp ebx, 068h
je short loc_829250
cmp ebx, 06Ch
je short loc_829248
cmp ebx, 077h
je short loc_82924b
loc_829243:
inc byte ptr [ebp - 04Ch]
jmp short loc_829256
loc_829248:
inc byte ptr [ebp - 04Fh]
loc_82924b:
inc byte ptr [ebp - 04Eh]
jmp short loc_829256
loc_829250:
dec byte ptr [ebp - 04Fh]
dec byte ptr [ebp - 04Eh]
loc_829256:
cmp byte ptr [ebp - 04Ch], 0
je near ptr loc_82919b
mov dword ptr [ebp - 048h], edi
mov dword ptr [ebp + 0Ch], esi
cmp byte ptr [ebp - 04Bh], 0
jne short loc_829280
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 060h], eax
add eax, 4
mov dword ptr [ebp + 010h], eax
mov ebx, dword ptr [eax - 4]
mov dword ptr [ebp - 064h], ebx
jmp short loc_829283
loc_829280:
mov ebx, dword ptr [ebp - 064h]
loc_829283:
and byte ptr [ebp - 04Ch], 0
cmp byte ptr [ebp - 04Eh], 0
jne short loc_8292a1
mov al, byte ptr [esi]
cmp al, 053h
je short loc_82929d
cmp al, 043h
je short loc_82929d
or byte ptr [ebp - 04Eh], 0FFh
jmp short loc_8292a1
loc_82929d:
mov byte ptr [ebp - 04Eh], 1
loc_8292a1:
movzx edi, byte ptr [esi]
or edi, 020h
mov dword ptr [ebp - 068h], edi
cmp edi, 06Eh
je short loc_8292d8
cmp edi, 063h
je near ptr loc_829338
cmp edi, 07Bh
je short loc_829338
loc_8292bd:
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp + 8]
call near ptr __inc
mov esi, eax
push esi
call near ptr _isspace
pop ecx
test eax, eax
jne short loc_8292bd
mov dword ptr [ebp - 028h], esi
loc_8292d8:
mov esi, dword ptr [ebp + 8]
loc_8292db:
mov ecx, dword ptr [ebp - 044h]
test ecx, ecx
je short loc_8292ec
cmp dword ptr [ebp - 048h], 0
je near ptr loc_829541
loc_8292ec:
cmp edi, 06Fh
jg near ptr loc_829510
je near ptr loc_829883
cmp edi, 063h
je near ptr loc_8294ef
cmp edi, 064h
je near ptr loc_829883
jle near ptr loc_829536
cmp edi, 067h
jle short loc_829362
cmp edi, 069h
je short loc_82934a
cmp edi, 06Eh
jne near ptr loc_829536
mov eax, dword ptr [ebp - 030h]
cmp byte ptr [ebp - 04Bh], 0
je near ptr loc_829a95
jmp near ptr loc_829ab5
loc_829338:
inc dword ptr [ebp - 030h]
mov esi, dword ptr [ebp + 8]
mov edx, esi
call near ptr __inc
mov dword ptr [ebp - 028h], eax
jmp short loc_8292db
loc_82934a:
push 064h
pop edi
loc_82934d:
mov ebx, dword ptr [ebp - 028h]
cmp ebx, 02Dh
jne near ptr loc_82977c
mov byte ptr [ebp - 04Ah], 1
jmp near ptr loc_829781
loc_829362:
lea esi, [ebp - 01C8h]
mov ebx, dword ptr [ebp - 028h]
cmp ebx, 02Dh
jne short loc_82937e
mov byte ptr [ebp - 01C8h], bl
lea esi, [ebp - 01C7h]
jmp short loc_829383
loc_82937e:
cmp ebx, 02Bh
jne short loc_82939a
loc_829383:
dec dword ptr [ebp - 048h]
inc dword ptr [ebp - 030h]
mov edi, dword ptr [ebp + 8]
mov edx, edi
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
jmp short loc_82939d
loc_82939a:
mov edi, dword ptr [ebp + 8]
loc_82939d:
cmp dword ptr [ebp - 044h], 0
je short loc_8293ac
cmp dword ptr [ebp - 048h], 015Dh
jle short loc_8293d4
loc_8293ac:
mov dword ptr [ebp - 048h], 015Dh
jmp short loc_8293d4
loc_8293b5:
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
je short loc_8293df
inc dword ptr [ebp - 040h]
mov byte ptr [esi], bl
inc esi
inc dword ptr [ebp - 030h]
mov edx, edi
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
loc_8293d4:
push ebx
call near ptr _isdigit
pop ecx
test eax, eax
jne short loc_8293b5
loc_8293df:
cmp byte ptr ds:[unk_8e37d4], bl
jne short loc_829431
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
je short loc_829431
inc dword ptr [ebp - 030h]
mov edx, edi
call near ptr __inc
mov ebx, eax
mov al, byte ptr ds:[unk_8e37d4]
mov byte ptr [esi], al
inc esi
jmp short loc_829423
loc_829407:
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
je short loc_829431
inc dword ptr [ebp - 040h]
mov byte ptr [esi], bl
inc esi
inc dword ptr [ebp - 030h]
mov edx, edi
call near ptr __inc
mov ebx, eax
loc_829423:
push ebx
mov dword ptr [ebp - 028h], ebx
call near ptr _isdigit
pop ecx
test eax, eax
jne short loc_829407
loc_829431:
cmp dword ptr [ebp - 040h], 0
je short loc_8294a6
cmp ebx, 065h
je short loc_829441
cmp ebx, 045h
jne short loc_8294a6
loc_829441:
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
je short loc_8294a6
mov byte ptr [esi], 065h
inc esi
inc dword ptr [ebp - 030h]
mov edx, edi
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
cmp ebx, 02Dh
jne short loc_829468
mov byte ptr [esi], al
inc esi
jmp short loc_82946d
loc_829468:
cmp ebx, 02Bh
jne short loc_82949b
loc_82946d:
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
jne short loc_82948c
and dword ptr [ebp - 048h], eax
jmp short loc_82949b
loc_82947c:
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
je short loc_8294a6
inc dword ptr [ebp - 040h]
mov byte ptr [esi], bl
inc esi
loc_82948c:
mov edx, edi
inc dword ptr [ebp - 030h]
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
loc_82949b:
push ebx
call near ptr _isdigit
pop ecx
test eax, eax
jne short loc_82947c
loc_8294a6:
dec dword ptr [ebp - 030h]
cmp ebx, -1
je short loc_8294b7
push edi
push ebx
call near ptr _ungetc
pop ecx
pop ecx
loc_8294b7:
cmp dword ptr [ebp - 040h], 0
je near ptr loc_829b41
cmp byte ptr [ebp - 04Bh], 0
jne near ptr loc_829ab5
inc dword ptr [ebp - 034h]
and byte ptr [esi], 0
lea eax, [ebp - 01C8h]
push eax
push dword ptr [ebp - 064h]
movsx eax, byte ptr [ebp - 04Fh]
dec eax
push eax
call dword ptr ds:[unk_8e30f8]
add esp, 0Ch
jmp near ptr loc_829ab5
loc_8294ef:
test ecx, ecx
jne short loc_8294fd
mov dword ptr [ebp - 044h], 1
inc dword ptr [ebp - 048h]
loc_8294fd:
cmp byte ptr [ebp - 04Eh], 0
jle near ptr loc_829688
mov byte ptr [ebp - 04Dh], 1
jmp near ptr loc_829688
loc_829510:
mov eax, edi
sub eax, 070h
je near ptr loc_82987f
sub eax, 3
je short loc_8294fd
dec eax
dec eax
je near ptr loc_829883
sub eax, 3
je near ptr loc_82934d
sub eax, 3
je short loc_829562
loc_829536:
mov eax, dword ptr [ebp + 0Ch]
movzx eax, byte ptr [eax]
cmp eax, dword ptr [ebp - 028h]
je short loc_82954a
loc_829541:
cmp dword ptr [ebp - 028h], -1
jmp near ptr loc_829b11
loc_82954a:
dec byte ptr [ebp - 029h]
cmp byte ptr [ebp - 04Bh], 0
jne near ptr loc_829ab5
mov eax, dword ptr [ebp - 060h]
mov dword ptr [ebp + 010h], eax
jmp near ptr loc_829ab5
loc_829562:
cmp byte ptr [ebp - 04Eh], 0
jle short loc_82956c
mov byte ptr [ebp - 04Dh], 1
loc_82956c:
mov edi, dword ptr [ebp + 0Ch]
inc edi
mov dword ptr [ebp + 0Ch], edi
mov dword ptr [ebp - 01CCh], edi
cmp byte ptr [edi], 05Eh
jne short loc_829589
inc edi
mov dword ptr [ebp - 01CCh], edi
or byte ptr [ebp - 049h], 0FFh
loc_829589:
mov ebx, dword ptr [ebp - 020h]
test ebx, ebx
jne short loc_8295e1
and dword ptr [ebp - 4], ebx
push 020h
pop eax
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov ebx, esp
mov dword ptr [ebp - 020h], ebx
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_8295e1
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
push 020h
call near ptr _malloc
pop ecx
mov dword ptr [ebp - 020h], eax
test eax, eax
jne short loc_8295cd
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp near ptr loc_829b41
loc_8295cd:
mov dword ptr [ebp - 024h], 1
or dword ptr [ebp - 4], 0FFFFFFFFh
mov edi, dword ptr [ebp - 01CCh]
mov ebx, dword ptr [ebp - 020h]
loc_8295e1:
push 020h
push 0
push ebx
call near ptr _memset
add esp, 0Ch
cmp dword ptr [ebp - 068h], 07Bh
jne short loc_829668
cmp byte ptr [edi], 05Dh
jne short loc_829668
mov dl, 05Dh
inc edi
mov byte ptr [ebx + 0Bh], 020h
jmp short loc_82966b
loc_829602:
inc edi
cmp al, 02Dh
jne short loc_829652
test dl, dl
je short loc_829652
mov cl, byte ptr [edi]
cmp cl, 05Dh
je short loc_829652
inc edi
db 03Ah,0D1h ; cmp dl, cl
jae short loc_82961b
mov al, cl
jmp short loc_82961f
loc_82961b:
mov al, dl
mov dl, cl
loc_82961f:
db 03Ah,0D0h ; cmp dl, al
ja short loc_82964e
movzx esi, dl
sub al, dl
inc al
movzx eax, al
mov dword ptr [ebp - 01D0h], eax
loc_829633:
mov eax, esi
shr eax, 3
add eax, ebx
mov ecx, esi
and ecx, 7
mov dl, 1
shl dl, cl
or byte ptr [eax], dl
inc esi
dec dword ptr [ebp - 01D0h]
jne short loc_829633
loc_82964e:
xor dl, dl
jmp short loc_82966b
loc_829652:
mov byte ptr [ebp - 039h], al
movzx ecx, al
mov eax, ecx
shr eax, 3
add eax, ebx
and ecx, 7
mov dl, 1
shl dl, cl
or byte ptr [eax], dl
loc_829668:
mov dl, byte ptr [ebp - 039h]
loc_82966b:
mov al, byte ptr [edi]
cmp al, 05Dh
jne short loc_829602
test al, al
je near ptr loc_829b41
mov ebx, dword ptr [ebp - 064h]
cmp dword ptr [ebp - 068h], 07Bh
jne short loc_829685
mov dword ptr [ebp + 0Ch], edi
loc_829685:
mov edi, dword ptr [ebp - 068h]
loc_829688:
mov esi, ebx
dec dword ptr [ebp - 030h]
cmp dword ptr [ebp - 028h], -1
je short loc_8296a0
push dword ptr [ebp + 8]
push dword ptr [ebp - 028h]
call near ptr _ungetc
pop ecx
pop ecx
loc_8296a0:
cmp dword ptr [ebp - 044h], 0
je short loc_8296b4
mov eax, dword ptr [ebp - 048h]
dec dword ptr [ebp - 048h]
test eax, eax
je near ptr loc_829846
loc_8296b4:
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp + 8]
call near ptr __inc
mov dword ptr [ebp - 028h], eax
cmp eax, -1
je near ptr loc_829833
cmp edi, 063h
je short loc_829714
cmp edi, 073h
jne short loc_8296e4
cmp eax, 9
jl short loc_8296df
cmp eax, 0Dh
jle short loc_8296e4
loc_8296df:
cmp eax, 020h
jne short loc_829714
loc_8296e4:
cmp edi, 07Bh
jne near ptr loc_829833
mov ecx, eax
and ecx, 7
xor edx, edx
inc edx
shl edx, cl
mov ecx, eax
sar ecx, 3
mov edi, dword ptr [ebp - 020h]
movsx ecx, byte ptr [ecx + edi*1]
movsx edi, byte ptr [ebp - 049h]
xor ecx, edi
db 085h,0D1h ; test ecx, edx
je near ptr loc_829833
mov edi, dword ptr [ebp - 068h]
loc_829714:
cmp byte ptr [ebp - 04Bh], 0
jne near ptr loc_82982d
cmp byte ptr [ebp - 04Dh], 0
je near ptr loc_829822
mov byte ptr [ebp - 01D4h], al
movzx eax, al
mov ecx, dword ptr ds:[unk_8e3780]
test byte ptr [ecx + eax*2 + 1], 080h
je short loc_82974f
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp + 8]
call near ptr __inc
mov byte ptr [ebp - 01D3h], al
loc_82974f:
push dword ptr ds:[unk_8e37d0]
lea eax, [ebp - 01D4h]
push eax
lea eax, [ebp - 01D8h]
push eax
call near ptr _mbtowc
add esp, 0Ch
mov ax, word ptr [ebp - 01D8h]
mov word ptr [ebx], ax
inc ebx
inc ebx
jmp near ptr loc_829825
loc_82977c:
cmp ebx, 02Bh
jne short loc_82979f
loc_829781:
dec dword ptr [ebp - 048h]
jne short loc_829790
test ecx, ecx
je short loc_829790
mov byte ptr [ebp - 04Ch], 1
jmp short loc_82979f
loc_829790:
inc dword ptr [ebp - 030h]
mov edx, esi
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
loc_82979f:
cmp ebx, 030h
jne near ptr loc_8298b4
inc dword ptr [ebp - 030h]
mov edx, esi
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
cmp bl, 078h
je short loc_8297fc
cmp bl, 058h
je short loc_8297fc
mov dword ptr [ebp - 040h], 1
cmp edi, 078h
je short loc_8297e3
cmp dword ptr [ebp - 044h], 0
je short loc_8297db
dec dword ptr [ebp - 048h]
jne short loc_8297db
inc byte ptr [ebp - 04Ch]
loc_8297db:
push 06Fh
loc_8297dd:
pop edi
jmp near ptr loc_8298b4
loc_8297e3:
dec dword ptr [ebp - 030h]
cmp ebx, -1
je short loc_8297f4
push esi
push ebx
call near ptr _ungetc
pop ecx
pop ecx
loc_8297f4:
push 030h
pop ebx
jmp near ptr loc_8298b1
loc_8297fc:
inc dword ptr [ebp - 030h]
mov edx, esi
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
cmp dword ptr [ebp - 044h], 0
je short loc_82981e
sub dword ptr [ebp - 048h], 2
cmp dword ptr [ebp - 048h], 1
jge short loc_82981e
inc byte ptr [ebp - 04Ch]
loc_82981e:
push 078h
jmp short loc_8297dd
loc_829822:
mov byte ptr [ebx], al
inc ebx
loc_829825:
mov dword ptr [ebp - 064h], ebx
jmp near ptr loc_8296a0
loc_82982d:
inc esi
jmp near ptr loc_8296a0
loc_829833:
dec dword ptr [ebp - 030h]
cmp eax, -1
je short loc_829846
push dword ptr [ebp + 8]
push eax
call near ptr _ungetc
pop ecx
pop ecx
loc_829846:
cmp esi, ebx
je near ptr loc_829b41
cmp byte ptr [ebp - 04Bh], 0
jne near ptr loc_829ab5
inc dword ptr [ebp - 034h]
cmp dword ptr [ebp - 068h], 063h
je near ptr loc_829ab5
mov eax, dword ptr [ebp - 064h]
cmp byte ptr [ebp - 04Dh], 0
je short loc_829877
and word ptr [eax], 0
jmp near ptr loc_829ab5
loc_829877:
and byte ptr [eax], 0
jmp near ptr loc_829ab5
loc_82987f:
mov byte ptr [ebp - 04Fh], 1
loc_829883:
mov ebx, dword ptr [ebp - 028h]
cmp ebx, 02Dh
jne short loc_829891
mov byte ptr [ebp - 04Ah], 1
jmp short loc_829896
loc_829891:
cmp ebx, 02Bh
jne short loc_8298b4
loc_829896:
dec dword ptr [ebp - 048h]
jne short loc_8298a5
test ecx, ecx
je short loc_8298a5
mov byte ptr [ebp - 04Ch], 1
jmp short loc_8298b4
loc_8298a5:
inc dword ptr [ebp - 030h]
mov edx, esi
call near ptr __inc
mov ebx, eax
loc_8298b1:
mov dword ptr [ebp - 028h], ebx
loc_8298b4:
cmp dword ptr [ebp - 054h], 0
je near ptr loc_8299b9
cmp byte ptr [ebp - 04Ch], 0
jne near ptr loc_829997
loc_8298c8:
cmp edi, 078h
je short loc_829913
cmp edi, 070h
je short loc_829913
push ebx
call near ptr _isdigit
pop ecx
test eax, eax
je short loc_829944
cmp edi, 06Fh
jne short loc_8298fc
cmp ebx, 038h
jge short loc_829944
mov eax, dword ptr [ebp - 05Ch]
mov ecx, dword ptr [ebp - 058h]
shld ecx, eax, 3
shl eax, 3
mov dword ptr [ebp - 05Ch], eax
mov dword ptr [ebp - 058h], ecx
jmp short loc_829947
loc_8298fc:
push 0
push 0Ah
push dword ptr [ebp - 058h]
push dword ptr [ebp - 05Ch]
call near ptr __allmul
mov dword ptr [ebp - 05Ch], eax
mov dword ptr [ebp - 058h], edx
jmp short loc_829947
loc_829913:
push ebx
call near ptr _isxdigit
pop ecx
test eax, eax
je short loc_829944
mov eax, dword ptr [ebp - 05Ch]
mov ecx, dword ptr [ebp - 058h]
shld ecx, eax, 4
shl eax, 4
mov dword ptr [ebp - 05Ch], eax
mov dword ptr [ebp - 058h], ecx
push ebx
call near ptr _isdigit
pop ecx
test eax, eax
jne short loc_829947
and ebx, 0FFFFFFDFh
sub ebx, 7
jmp short loc_829947
loc_829944:
inc byte ptr [ebp - 04Ch]
loc_829947:
cmp byte ptr [ebp - 04Ch], 0
jne short loc_829979
inc dword ptr [ebp - 040h]
lea eax, [ebx - 030h]
cdq
add dword ptr [ebp - 05Ch], eax
adc dword ptr [ebp - 058h], edx
cmp dword ptr [ebp - 044h], 0
je short loc_82996b
dec dword ptr [ebp - 048h]
jne short loc_82996b
mov byte ptr [ebp - 04Ch], 1
jmp short loc_82998a
loc_82996b:
inc dword ptr [ebp - 030h]
mov edx, esi
call near ptr __inc
mov ebx, eax
jmp short loc_82998a
loc_829979:
dec dword ptr [ebp - 030h]
cmp ebx, -1
je short loc_82998a
push esi
push ebx
call near ptr _ungetc
pop ecx
pop ecx
loc_82998a:
cmp byte ptr [ebp - 04Ch], 0
je near ptr loc_8298c8
mov dword ptr [ebp - 028h], ebx
loc_829997:
cmp byte ptr [ebp - 04Ah], 0
je near ptr loc_829a73
mov eax, dword ptr [ebp - 05Ch]
neg eax
mov ecx, dword ptr [ebp - 058h]
adc ecx, 0
neg ecx
mov dword ptr [ebp - 05Ch], eax
mov dword ptr [ebp - 058h], ecx
jmp near ptr loc_829a73
loc_8299b9:
cmp byte ptr [ebp - 04Ch], 0
jne near ptr loc_829a6a
loc_8299c3:
cmp edi, 078h
je short loc_8299f5
cmp edi, 070h
je short loc_8299f5
push ebx
call near ptr _isdigit
pop ecx
test eax, eax
je short loc_829a17
cmp edi, 06Fh
jne short loc_8299e8
cmp ebx, 038h
jge short loc_829a17
shl dword ptr [ebp - 038h], 3
jmp short loc_829a1a
loc_8299e8:
mov eax, dword ptr [ebp - 038h]
lea eax, [eax + eax*4]
shl eax, 1
mov dword ptr [ebp - 038h], eax
jmp short loc_829a1a
loc_8299f5:
push ebx
call near ptr _isxdigit
pop ecx
test eax, eax
je short loc_829a17
shl dword ptr [ebp - 038h], 4
push ebx
call near ptr _isdigit
pop ecx
test eax, eax
jne short loc_829a1a
and ebx, 0FFFFFFDFh
sub ebx, 7
jmp short loc_829a1a
loc_829a17:
inc byte ptr [ebp - 04Ch]
loc_829a1a:
cmp byte ptr [ebp - 04Ch], 0
jne short loc_829a4c
inc dword ptr [ebp - 040h]
mov eax, dword ptr [ebp - 038h]
lea eax, [eax + ebx*1 - 030h]
mov dword ptr [ebp - 038h], eax
cmp dword ptr [ebp - 044h], 0
je short loc_829a3e
dec dword ptr [ebp - 048h]
jne short loc_829a3e
mov byte ptr [ebp - 04Ch], 1
jmp short loc_829a5d
loc_829a3e:
inc dword ptr [ebp - 030h]
mov edx, esi
call near ptr __inc
mov ebx, eax
jmp short loc_829a5d
loc_829a4c:
dec dword ptr [ebp - 030h]
cmp ebx, -1
je short loc_829a5d
push esi
push ebx
call near ptr _ungetc
pop ecx
pop ecx
loc_829a5d:
cmp byte ptr [ebp - 04Ch], 0
je near ptr loc_8299c3
mov dword ptr [ebp - 028h], ebx
loc_829a6a:
cmp byte ptr [ebp - 04Ah], 0
je short loc_829a73
neg dword ptr [ebp - 038h]
loc_829a73:
cmp edi, 046h
jne short loc_829a7c
and dword ptr [ebp - 040h], 0
loc_829a7c:
cmp dword ptr [ebp - 040h], 0
je near ptr loc_829b41
cmp byte ptr [ebp - 04Bh], 0
jne short loc_829ab5
inc dword ptr [ebp - 034h]
mov ebx, dword ptr [ebp - 064h]
mov eax, dword ptr [ebp - 038h]
loc_829a95:
cmp dword ptr [ebp - 054h], 0
je short loc_829aa8
mov eax, dword ptr [ebp - 05Ch]
mov dword ptr [ebx], eax
mov eax, dword ptr [ebp - 058h]
mov dword ptr [ebx + 4], eax
jmp short loc_829ab5
loc_829aa8:
cmp byte ptr [ebp - 04Fh], 0
je short loc_829ab2
mov dword ptr [ebx], eax
jmp short loc_829ab5
loc_829ab2:
mov word ptr [ebx], ax
loc_829ab5:
inc byte ptr [ebp - 029h]
inc dword ptr [ebp + 0Ch]
jmp short loc_829b25
loc_829abd:
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp + 8]
call near ptr __inc
mov ebx, eax
mov dword ptr [ebp - 028h], ebx
movzx eax, byte ptr [esi]
inc esi
mov dword ptr [ebp + 0Ch], esi
cmp eax, ebx
jne short loc_829b0e
movzx eax, bl
mov ecx, dword ptr ds:[unk_8e3780]
test byte ptr [ecx + eax*2 + 1], 080h
je short loc_829b25
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp + 8]
call near ptr __inc
movzx ecx, byte ptr [esi]
inc esi
mov dword ptr [ebp + 0Ch], esi
cmp ecx, eax
je short loc_829b22
cmp eax, -1
je short loc_829b0e
push dword ptr [ebp + 8]
push eax
call near ptr _ungetc
pop ecx
pop ecx
loc_829b0e:
cmp ebx, -1
loc_829b11:
je short loc_829b41
push dword ptr [ebp + 8]
push dword ptr [ebp - 028h]
call near ptr _ungetc
pop ecx
pop ecx
jmp short loc_829b41
loc_829b22:
dec dword ptr [ebp - 030h]
loc_829b25:
cmp dword ptr [ebp - 028h], -1
jne near ptr loc_829102
mov eax, dword ptr [ebp + 0Ch]
cmp byte ptr [eax], 025h
jne short loc_829b41
cmp byte ptr [eax + 1], 06Eh
je near ptr loc_829102
loc_829b41:
cmp dword ptr [ebp - 024h], 1
jne short loc_829b50
push dword ptr [ebp - 020h]
call near ptr _free
pop ecx
loc_829b50:
mov eax, dword ptr [ebp - 034h]
cmp dword ptr [ebp - 028h], -1
jne short loc_829b65
test eax, eax
jne short loc_829b65
cmp byte ptr [ebp - 029h], al
jne short loc_829b65
or eax, 0FFFFFFFFh
loc_829b65:
lea esp, [ebp - 01E4h]
mov ecx, dword ptr [ebp - 01Ch]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
call near ptr __SEH_epilog
ret
db 0CCh,0CCh,0CCh,0CCh
.text ends
end
