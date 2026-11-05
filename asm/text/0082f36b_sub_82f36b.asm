.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___ascii_stricmp:near
extern __chkstk:near
extern __imp__GetDateFormatA@24:byte
extern __imp__GetTimeFormatA@24:byte
extern __try:near
extern _free:near
extern _malloc:near
extern aAP:byte
extern aAmPm:byte
extern sub_82f12b:near
extern sub_8338f9:near
extern unk_88c3e8:byte
public sub_82f36b
public loc_82f38e
public loc_82f396
public loc_82f39f
public loc_82f3c4
public loc_82f43e
public loc_82f442
public loc_82f455
public loc_82f46f
public loc_82f493
public loc_82f4ad
public loc_82f4c3
public loc_82f4d3
public loc_82f4e5
public loc_82f524
public loc_82f53a
public loc_82f555
public loc_82f55e
public loc_82f565
public loc_82f56e
public loc_82f579
public loc_82f580
public loc_82f589
public loc_82f59d
public loc_82f5a0
public loc_82f5a9
public loc_82f5b6
public loc_82f5e3
public loc_82f5ee
public loc_82f5f9
public loc_82f5ff
public loc_82f61a
public loc_82f623
public loc_82f62a
public loc_82f633
public loc_82f671
public loc_82f67a
public loc_82f68e
public loc_82f694
public loc_82f698
public loc_82f6bf
public loc_82f6d3
public loc_82f6db
public loc_82f6e5
public loc_82f6ec
public loc_82f6f2
public loc_82f6fc
public loc_82f703
public loc_82f709
public loc_82f713
public loc_82f71a
public loc_82f71e
public loc_82f73f
public loc_82f75f
public loc_82f76a
public loc_82f774
.text segment byte public use32 'CODE'
sub_82f36b:
push 03Ch
push offset unk_88c3e8
call near ptr __try
mov eax, dword ptr [ebp + 0Ch]
xor esi, esi
sub eax, esi
je short loc_82f396
dec eax
mov eax, dword ptr [ebp + 01Ch]
je short loc_82f38e
mov ebx, dword ptr [eax + 0A8h]
jmp short loc_82f39f
loc_82f38e:
mov ebx, dword ptr [eax + 0A4h]
jmp short loc_82f39f
loc_82f396:
mov eax, dword ptr [ebp + 01Ch]
mov ebx, dword ptr [eax + 0A0h]
loc_82f39f:
mov dword ptr [ebp - 01Ch], ebx
mov edx, dword ptr [ebp + 01Ch]
cmp dword ptr [edx + 0B0h], 1
je near ptr loc_82f4c3
cmp dword ptr [ebp + 0Ch], 2
mov ecx, dword ptr ds:[__imp__GetDateFormatA@24]
jne short loc_82f3c4
mov ecx, dword ptr ds:[__imp__GetTimeFormatA@24]
loc_82f3c4:
mov dword ptr [ebp - 020h], ecx
mov eax, dword ptr [ebp + 010h]
mov di, word ptr [eax + 014h]
add di, 076Ch
mov word ptr [ebp - 030h], di
mov di, word ptr [eax + 010h]
inc di
mov word ptr [ebp - 02Eh], di
mov di, word ptr [eax + 0Ch]
mov word ptr [ebp - 02Ah], di
mov di, word ptr [eax + 8]
mov word ptr [ebp - 028h], di
mov di, word ptr [eax + 4]
mov word ptr [ebp - 026h], di
mov ax, word ptr [eax]
mov word ptr [ebp - 024h], ax
mov word ptr [ebp - 022h], si
push esi
push esi
push ebx
lea eax, [ebp - 030h]
push eax
push esi
push dword ptr [edx + 0ACh]
call ecx
mov dword ptr [ebp - 034h], eax
cmp eax, esi
je near ptr loc_82f4c3
mov dword ptr [ebp - 038h], esi
mov dword ptr [ebp - 4], esi
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov edi, esp
mov dword ptr [ebp - 03Ch], edi
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_82f455
loc_82f43e:
xor eax, eax
inc eax
ret
loc_82f442:
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor edi, edi
or dword ptr [ebp - 4], 0FFFFFFFFh
mov ebx, dword ptr [ebp - 01Ch]
xor esi, esi
loc_82f455:
cmp edi, esi
jne short loc_82f46f
push dword ptr [ebp - 034h]
call near ptr _malloc
pop ecx
mov edi, eax
cmp edi, esi
je short loc_82f4c3
mov dword ptr [ebp - 038h], 1
loc_82f46f:
mov dword ptr [ebp - 040h], edi
push dword ptr [ebp - 034h]
push edi
push ebx
lea eax, [ebp - 030h]
push eax
push esi
mov eax, dword ptr [ebp + 01Ch]
push dword ptr [eax + 0ACh]
call dword ptr [ebp - 020h]
dec eax
cmp eax, esi
jle short loc_82f4ad
mov esi, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 014h]
loc_82f493:
cmp dword ptr [esi], 0
jbe short loc_82f4ad
mov edx, dword ptr [ecx]
mov ebx, dword ptr [ebp - 040h]
mov bl, byte ptr [ebx]
mov byte ptr [edx], bl
inc dword ptr [ecx]
inc dword ptr [ebp - 040h]
dec dword ptr [esi]
dec eax
test eax, eax
jg short loc_82f493
loc_82f4ad:
cmp dword ptr [ebp - 038h], 0
je near ptr loc_82f774
push edi
call near ptr _free
pop ecx
jmp near ptr loc_82f774
loc_82f4c3:
mov cl, byte ptr [ebx]
test cl, cl
je near ptr loc_82f774
mov edi, dword ptr [ebp + 018h]
mov esi, dword ptr [ebp + 014h]
loc_82f4d3:
xor edx, edx
cmp dword ptr [edi], edx
je near ptr loc_82f774
and byte ptr [ebp - 041h], dl
mov dword ptr [ebp - 048h], edx
mov eax, ebx
loc_82f4e5:
inc eax
inc edx
cmp byte ptr [eax], cl
je short loc_82f4e5
mov dword ptr [ebp - 04Ch], edx
mov dword ptr [ebp - 040h], eax
movsx ecx, cl
cmp ecx, 064h
jg near ptr loc_82f633
je near ptr loc_82f5ff
cmp ecx, 027h
je near ptr loc_82f5a9
cmp ecx, 041h
je short loc_82f524
cmp ecx, 048h
je short loc_82f56e
cmp ecx, 04Dh
je short loc_82f53a
cmp ecx, 061h
jne near ptr loc_82f71e
loc_82f524:
push offset aAmPm
push ebx
call near ptr ___ascii_stricmp
pop ecx
pop ecx
test eax, eax
jne short loc_82f589
lea eax, [ebx + 5]
jmp short loc_82f59d
loc_82f53a:
mov ecx, edx
dec ecx
je short loc_82f55e
dec ecx
je short loc_82f565
dec ecx
je short loc_82f555
dec ecx
jne near ptr loc_82f71e
mov byte ptr [ebp - 041h], 042h
jmp near ptr loc_82f71e
loc_82f555:
mov byte ptr [ebp - 041h], 062h
jmp near ptr loc_82f71e
loc_82f55e:
mov dword ptr [ebp - 048h], 1
loc_82f565:
mov byte ptr [ebp - 041h], 06Dh
jmp near ptr loc_82f71e
loc_82f56e:
dec edx
je short loc_82f579
dec edx
je short loc_82f580
jmp near ptr loc_82f71e
loc_82f579:
mov dword ptr [ebp - 048h], 1
loc_82f580:
mov byte ptr [ebp - 041h], 048h
jmp near ptr loc_82f71e
loc_82f589:
push offset aAP
push ebx
call near ptr ___ascii_stricmp
pop ecx
pop ecx
test eax, eax
jne short loc_82f5a0
lea eax, [ebx + 3]
loc_82f59d:
mov dword ptr [ebp - 040h], eax
loc_82f5a0:
mov byte ptr [ebp - 041h], 070h
jmp near ptr loc_82f71e
loc_82f5a9:
add ebx, edx
test dl, 1
je near ptr loc_82f76a
jmp short loc_82f5ee
loc_82f5b6:
cmp dword ptr [edi], 0
je near ptr loc_82f76a
cmp al, 027h
je short loc_82f5f9
movzx ecx, al
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx + 048h]
test byte ptr [edx + ecx*2 + 1], 080h
je short loc_82f5e3
mov ecx, dword ptr [edi]
cmp ecx, 1
jbe short loc_82f5e3
mov ecx, dword ptr [esi]
mov byte ptr [ecx], al
inc dword ptr [esi]
inc ebx
dec dword ptr [edi]
loc_82f5e3:
mov eax, dword ptr [esi]
mov cl, byte ptr [ebx]
mov byte ptr [eax], cl
inc dword ptr [esi]
inc ebx
dec dword ptr [edi]
loc_82f5ee:
mov al, byte ptr [ebx]
test al, al
jne short loc_82f5b6
jmp near ptr loc_82f76a
loc_82f5f9:
inc ebx
jmp near ptr loc_82f76a
loc_82f5ff:
mov ecx, edx
dec ecx
je short loc_82f623
dec ecx
je short loc_82f62a
dec ecx
je short loc_82f61a
dec ecx
jne near ptr loc_82f71e
mov byte ptr [ebp - 041h], 041h
jmp near ptr loc_82f71e
loc_82f61a:
mov byte ptr [ebp - 041h], 061h
jmp near ptr loc_82f71e
loc_82f623:
mov dword ptr [ebp - 048h], 1
loc_82f62a:
mov byte ptr [ebp - 041h], 064h
jmp near ptr loc_82f71e
loc_82f633:
sub ecx, 068h
je near ptr loc_82f709
sub ecx, 5
je near ptr loc_82f6f2
sub ecx, 6
je near ptr loc_82f6db
dec ecx
je short loc_82f67a
sub ecx, 5
jne near ptr loc_82f71e
mov ecx, edx
dec ecx
dec ecx
je short loc_82f671
dec ecx
dec ecx
jne near ptr loc_82f71e
mov byte ptr [ebp - 041h], 059h
jmp near ptr loc_82f71e
loc_82f671:
mov byte ptr [ebp - 041h], 079h
jmp near ptr loc_82f71e
loc_82f67a:
mov eax, dword ptr [ebp + 010h]
cmp dword ptr [eax + 8], 0Bh
mov eax, dword ptr [ebp + 01Ch]
jg short loc_82f68e
mov eax, dword ptr [eax + 098h]
jmp short loc_82f694
loc_82f68e:
mov eax, dword ptr [eax + 09Ch]
loc_82f694:
test edx, edx
jle short loc_82f6d3
loc_82f698:
cmp dword ptr [edi], 0
jbe short loc_82f6d3
mov cl, byte ptr [eax]
movzx edx, cl
mov ebx, dword ptr [ebp + 8]
mov ebx, dword ptr [ebx + 048h]
test byte ptr [ebx + edx*2 + 1], 080h
je short loc_82f6bf
mov edx, dword ptr [edi]
cmp edx, 1
jbe short loc_82f6bf
mov edx, dword ptr [esi]
mov byte ptr [edx], cl
inc dword ptr [esi]
inc eax
dec dword ptr [edi]
loc_82f6bf:
mov ecx, dword ptr [esi]
mov dl, byte ptr [eax]
mov byte ptr [ecx], dl
inc dword ptr [esi]
inc eax
dec dword ptr [edi]
dec dword ptr [ebp - 04Ch]
cmp dword ptr [ebp - 04Ch], 0
jg short loc_82f698
loc_82f6d3:
mov ebx, dword ptr [ebp - 040h]
jmp near ptr loc_82f76a
loc_82f6db:
mov ecx, edx
dec ecx
je short loc_82f6e5
dec ecx
je short loc_82f6ec
jmp short loc_82f71e
loc_82f6e5:
mov dword ptr [ebp - 048h], 1
loc_82f6ec:
mov byte ptr [ebp - 041h], 053h
jmp short loc_82f71e
loc_82f6f2:
mov ecx, edx
dec ecx
je short loc_82f6fc
dec ecx
je short loc_82f703
jmp short loc_82f71e
loc_82f6fc:
mov dword ptr [ebp - 048h], 1
loc_82f703:
mov byte ptr [ebp - 041h], 04Dh
jmp short loc_82f71e
loc_82f709:
mov ecx, edx
dec ecx
je short loc_82f713
dec ecx
je short loc_82f71a
jmp short loc_82f71e
loc_82f713:
mov dword ptr [ebp - 048h], 1
loc_82f71a:
mov byte ptr [ebp - 041h], 049h
loc_82f71e:
mov al, byte ptr [ebp - 041h]
test al, al
je short loc_82f73f
push dword ptr [ebp - 048h]
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 8]
mov ebx, edi
mov ecx, esi
mov edx, dword ptr [ebp + 010h]
call near ptr sub_82f12b
add esp, 0Ch
jmp short loc_82f6d3
loc_82f73f:
mov al, byte ptr [ebx]
movzx ecx, al
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx + 048h]
test byte ptr [edx + ecx*2 + 1], 080h
je short loc_82f75f
cmp dword ptr [edi], 1
jbe short loc_82f75f
mov ecx, dword ptr [esi]
mov byte ptr [ecx], al
inc dword ptr [esi]
inc ebx
dec dword ptr [edi]
loc_82f75f:
mov eax, dword ptr [esi]
mov cl, byte ptr [ebx]
mov byte ptr [eax], cl
inc dword ptr [esi]
inc ebx
dec dword ptr [edi]
loc_82f76a:
mov cl, byte ptr [ebx]
test cl, cl
jne near ptr loc_82f4d3
loc_82f774:
lea esp, [ebp - 058h]
call near ptr __SEH_epilog
ret
.text ends
end
