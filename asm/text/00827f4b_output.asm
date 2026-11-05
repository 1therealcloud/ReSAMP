.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __aulldvrm:near
extern _free:near
extern _malloc:near
extern _strlen:near
extern _wctomb:near
extern _write_char:near
extern _write_multi_char:near
extern _write_string:near
extern sub_82aad4:near
extern unk_888368:byte
extern unk_888388:byte
extern unk_8e30f0:byte
extern unk_8e30f4:byte
extern unk_8e30fc:byte
extern unk_8e3120:byte
extern unk_8e3124:byte
extern unk_8e31bc:byte
extern unk_8e3780:byte
public __output
public loc_827f80
public loc_827f83
public loc_827faa
public loc_827fac
public loc_827fcc
public loc_827fe9
public loc_828011
public loc_82801a
public loc_828023
public loc_82802c
public loc_828035
public loc_82805b
public loc_828070
public loc_828079
public loc_82809c
public loc_8280b1
public loc_8280d2
public loc_8280db
public loc_8280e4
public loc_8280fe
public loc_828116
public loc_82814a
public loc_828171
public loc_828183
public loc_8281cd
public loc_8281da
public loc_8281ff
public loc_82820e
public loc_828218
public loc_82823b
public loc_828247
public loc_828279
public loc_82828a
public loc_82828e
public loc_828295
public loc_8282b8
public loc_8282c8
public loc_8282d6
public loc_828308
public loc_828311
public loc_82831f
public loc_82832f
public loc_82833c
public loc_828363
public loc_828366
public loc_8283ab
public loc_8283bc
public loc_8283c9
public loc_8283ca
public loc_8283d5
public loc_828414
public loc_82841d
public loc_828421
public loc_82842b
public loc_828437
public loc_82843c
public loc_828443
public loc_828447
public loc_82844f
public loc_828456
public loc_828459
public loc_828482
public loc_82849c
public loc_8284b5
public loc_8284ba
public loc_8284c6
public loc_8284db
public loc_8284de
public loc_8284e4
public loc_8284ee
public loc_8284fd
public loc_828508
public loc_828513
public loc_828522
public loc_828533
public loc_82853d
public loc_828540
public loc_828550
public loc_82856f
public loc_828574
public loc_828591
public loc_82859b
public loc_82859e
public loc_8285bb
public loc_8285c6
public loc_8285cf
public loc_8285d6
public loc_8285f5
public loc_828620
public loc_828635
public loc_828667
public loc_828676
public loc_82868d
public loc_8286a0
public loc_8286ad
public loc_8286af
public loc_8286c0
.text segment byte public use32 'CODE'
__output:
push ebp
mov ebp, esp
sub esp, 0254h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov dword ptr [ebp - 4], eax
xor eax, eax
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [ebp + 0Ch]
mov bl, byte ptr [eax]
xor ecx, ecx
test bl, bl
db 0Fh,084h,035h,07h,00h,00h ; je 0x8286af
push esi
push edi
mov edi, eax
jmp short loc_827f83
loc_827f80:
mov ecx, dword ptr [ebp - 038h]
loc_827f83:
inc edi
cmp dword ptr [ebp - 018h], 0
mov dword ptr [ebp + 0Ch], edi
db 0Fh,08Ch,01Ch,07h,00h,00h ; jl 0x8286ad
cmp bl, 020h
jl short loc_827faa
cmp bl, 078h
jg short loc_827faa
movsx eax, bl
movsx eax, byte ptr [eax + unk_888368]
and eax, 0Fh
jmp short loc_827fac
loc_827faa:
xor eax, eax
loc_827fac:
movsx eax, byte ptr [ecx + eax*8 + unk_888388]
push 7
sar eax, 4
pop ecx
cmp eax, ecx
mov dword ptr [ebp - 038h], eax
db 0Fh,087h,0DBh,06h,00h,00h ; ja 0x8286a0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x8286c0]
dd offset loc_8286c0
loc_827fcc:
xor eax, eax
or dword ptr [ebp - 0Ch], 0FFFFFFFFh
mov dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp - 034h], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 028h], eax
jmp near ptr loc_8286a0
loc_827fe9:
movsx eax, bl
sub eax, 020h
je short loc_82802c
sub eax, 3
je short loc_828023
sub eax, 8
je short loc_82801a
dec eax
dec eax
je short loc_828011
sub eax, 3
jne near ptr loc_8286a0
or dword ptr [ebp - 8], 8
jmp near ptr loc_8286a0
loc_828011:
or dword ptr [ebp - 8], 4
jmp near ptr loc_8286a0
loc_82801a:
or dword ptr [ebp - 8], 1
jmp near ptr loc_8286a0
loc_828023:
or byte ptr [ebp - 8], 080h
jmp near ptr loc_8286a0
loc_82802c:
or dword ptr [ebp - 8], 2
jmp near ptr loc_8286a0
loc_828035:
cmp bl, 02Ah
jne short loc_82805b
add dword ptr [ebp + 010h], 4
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax - 4]
test eax, eax
mov dword ptr [ebp - 024h], eax
jge near ptr loc_8286a0
or dword ptr [ebp - 8], 4
neg dword ptr [ebp - 024h]
jmp near ptr loc_8286a0
loc_82805b:
mov eax, dword ptr [ebp - 024h]
movsx ecx, bl
lea eax, [eax + eax*4]
lea eax, [ecx + eax*2 - 030h]
mov dword ptr [ebp - 024h], eax
jmp near ptr loc_8286a0
loc_828070:
and dword ptr [ebp - 0Ch], 0
jmp near ptr loc_8286a0
loc_828079:
cmp bl, 02Ah
jne short loc_82809c
add dword ptr [ebp + 010h], 4
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax - 4]
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jge near ptr loc_8286a0
or dword ptr [ebp - 0Ch], 0FFFFFFFFh
jmp near ptr loc_8286a0
loc_82809c:
mov eax, dword ptr [ebp - 0Ch]
movsx ecx, bl
lea eax, [eax + eax*4]
lea eax, [ecx + eax*2 - 030h]
mov dword ptr [ebp - 0Ch], eax
jmp near ptr loc_8286a0
loc_8280b1:
cmp bl, 049h
je short loc_8280e4
cmp bl, 068h
je short loc_8280db
cmp bl, 06Ch
je short loc_8280d2
cmp bl, 077h
jne near ptr loc_8286a0
or byte ptr [ebp - 7], 8
jmp near ptr loc_8286a0
loc_8280d2:
or dword ptr [ebp - 8], 010h
jmp near ptr loc_8286a0
loc_8280db:
or dword ptr [ebp - 8], 020h
jmp near ptr loc_8286a0
loc_8280e4:
mov al, byte ptr [edi]
cmp al, 036h
jne short loc_8280fe
cmp byte ptr [edi + 1], 034h
jne short loc_8280fe
inc edi
inc edi
or byte ptr [ebp - 7], 080h
mov dword ptr [ebp + 0Ch], edi
jmp near ptr loc_8286a0
loc_8280fe:
cmp al, 033h
jne short loc_828116
cmp byte ptr [edi + 1], 032h
jne short loc_828116
inc edi
inc edi
and byte ptr [ebp - 7], 07Fh
mov dword ptr [ebp + 0Ch], edi
jmp near ptr loc_8286a0
loc_828116:
cmp al, 064h
je near ptr loc_8286a0
cmp al, 069h
je near ptr loc_8286a0
cmp al, 06Fh
je near ptr loc_8286a0
cmp al, 075h
je near ptr loc_8286a0
cmp al, 078h
je near ptr loc_8286a0
cmp al, 058h
je near ptr loc_8286a0
and dword ptr [ebp - 038h], 0
loc_82814a:
mov ecx, dword ptr ds:[unk_8e3780]
and dword ptr [ebp - 028h], 0
movzx eax, bl
test byte ptr [ecx + eax*2 + 1], 080h
je short loc_828171
mov ecx, dword ptr [ebp + 8]
lea esi, [ebp - 018h]
mov al, bl
call near ptr _write_char
mov bl, byte ptr [edi]
inc edi
mov dword ptr [ebp + 0Ch], edi
loc_828171:
mov ecx, dword ptr [ebp + 8]
lea esi, [ebp - 018h]
mov al, bl
call near ptr _write_char
jmp near ptr loc_8286a0
loc_828183:
movsx eax, bl
cmp eax, 067h
jg near ptr loc_8283d5
cmp eax, 065h
jge near ptr loc_828218
cmp eax, 058h
jg near ptr loc_828279
je near ptr loc_828456
sub eax, 043h
je near ptr loc_82823b
dec eax
dec eax
je short loc_82820e
dec eax
dec eax
je short loc_82820e
sub eax, 0Ch
jne near ptr loc_82859e
test word ptr [ebp - 8], 0830h
jne short loc_8281cd
or byte ptr [ebp - 7], 8
loc_8281cd:
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, -1
jne short loc_8281da
mov ecx, 07FFFFFFFh
loc_8281da:
add dword ptr [ebp + 010h], 4
test word ptr [ebp - 8], 0810h
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax - 4]
mov dword ptr [ebp - 010h], eax
je near ptr loc_82842b
test eax, eax
jne short loc_8281ff
mov eax, dword ptr ds:[unk_8e3124]
mov dword ptr [ebp - 010h], eax
loc_8281ff:
mov eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 028h], 1
jmp near ptr loc_82841d
loc_82820e:
mov dword ptr [ebp - 03Ch], 1
add bl, 020h
loc_828218:
or dword ptr [ebp - 8], 040h
cmp dword ptr [ebp - 0Ch], 0
lea esi, [ebp - 0254h]
mov dword ptr [ebp - 010h], esi
jge near ptr loc_82831f
mov dword ptr [ebp - 0Ch], 6
jmp near ptr loc_828366
loc_82823b:
test word ptr [ebp - 8], 0830h
jne short loc_828247
or byte ptr [ebp - 7], 8
loc_828247:
add dword ptr [ebp + 010h], 4
test word ptr [ebp - 8], 0810h
mov eax, dword ptr [ebp + 010h]
je short loc_8282b8
movsx eax, word ptr [eax - 4]
push eax
lea eax, [ebp - 0254h]
push eax
call near ptr _wctomb
test eax, eax
pop ecx
pop ecx
mov dword ptr [ebp - 014h], eax
jge short loc_8282c8
mov dword ptr [ebp - 034h], 1
jmp short loc_8282c8
loc_828279:
sub eax, 05Ah
je short loc_8282d6
sub eax, 9
je short loc_828247
dec eax
jne near ptr loc_82859e
loc_82828a:
or dword ptr [ebp - 8], 040h
loc_82828e:
mov dword ptr [ebp - 014h], 0Ah
loc_828295:
mov ebx, dword ptr [ebp - 8]
mov esi, 08000h
db 085h,0DEh ; test esi, ebx
je near ptr loc_8284c6
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
add ecx, 8
mov dword ptr [ebp + 010h], ecx
jmp near ptr loc_8284ee
loc_8282b8:
mov al, byte ptr [eax - 4]
mov byte ptr [ebp - 0254h], al
mov dword ptr [ebp - 014h], 1
loc_8282c8:
lea eax, [ebp - 0254h]
mov dword ptr [ebp - 010h], eax
jmp near ptr loc_82859e
loc_8282d6:
add dword ptr [ebp + 010h], 4
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax - 4]
test eax, eax
je short loc_828311
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_828311
test byte ptr [ebp - 7], 8
movsx eax, word ptr [eax]
mov dword ptr [ebp - 010h], ecx
je short loc_828308
cdq
sub eax, edx
sar eax, 1
mov dword ptr [ebp - 028h], 1
jmp near ptr loc_82859b
loc_828308:
and dword ptr [ebp - 028h], 0
jmp near ptr loc_82859b
loc_828311:
mov eax, dword ptr ds:[unk_8e3120]
mov dword ptr [ebp - 010h], eax
push eax
jmp near ptr loc_8283ca
loc_82831f:
jne short loc_82832f
cmp bl, 067h
jne short loc_828366
mov dword ptr [ebp - 0Ch], 1
jmp short loc_828366
loc_82832f:
mov eax, 0200h
cmp dword ptr [ebp - 0Ch], eax
jle short loc_82833c
mov dword ptr [ebp - 0Ch], eax
loc_82833c:
mov edi, 0A3h
cmp dword ptr [ebp - 0Ch], edi
jle short loc_828366
mov eax, dword ptr [ebp - 0Ch]
add eax, 015Dh
push eax
call near ptr _malloc
test eax, eax
pop ecx
mov dword ptr [ebp - 02Ch], eax
je short loc_828363
mov dword ptr [ebp - 010h], eax
mov esi, eax
jmp short loc_828366
loc_828363:
mov dword ptr [ebp - 0Ch], edi
loc_828366:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [eax]
push dword ptr [ebp - 03Ch]
add eax, 8
push dword ptr [ebp - 0Ch]
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [eax - 4]
mov dword ptr [ebp - 048h], eax
movsx eax, bl
push eax
lea eax, [ebp - 04Ch]
push esi
push eax
mov dword ptr [ebp - 04Ch], ecx
call dword ptr ds:[unk_8e30f0]
mov edi, dword ptr [ebp - 8]
add esp, 014h
and edi, 080h
je short loc_8283ab
cmp dword ptr [ebp - 0Ch], 0
jne short loc_8283ab
push esi
call dword ptr ds:[unk_8e30fc]
pop ecx
loc_8283ab:
cmp bl, 067h
jne short loc_8283bc
test edi, edi
jne short loc_8283bc
push esi
call dword ptr ds:[unk_8e30f4]
pop ecx
loc_8283bc:
cmp byte ptr [esi], 02Dh
jne short loc_8283c9
or byte ptr [ebp - 7], 1
inc esi
mov dword ptr [ebp - 010h], esi
loc_8283c9:
push esi
loc_8283ca:
call near ptr _strlen
pop ecx
jmp near ptr loc_82859b
loc_8283d5:
sub eax, 069h
je near ptr loc_82828a
sub eax, 5
je near ptr loc_82849c
dec eax
je near ptr loc_828482
dec eax
je short loc_82844f
sub eax, 3
je near ptr loc_8281cd
dec eax
dec eax
je near ptr loc_82828e
sub eax, 3
jne near ptr loc_82859e
mov dword ptr [ebp - 030h], 027h
jmp short loc_828459
loc_828414:
dec ecx
cmp word ptr [eax], 0
je short loc_828421
inc eax
inc eax
loc_82841d:
test ecx, ecx
jne short loc_828414
loc_828421:
sub eax, dword ptr [ebp - 010h]
sar eax, 1
jmp near ptr loc_82859b
loc_82842b:
test eax, eax
jne short loc_828437
mov eax, dword ptr ds:[unk_8e3120]
mov dword ptr [ebp - 010h], eax
loc_828437:
mov eax, dword ptr [ebp - 010h]
jmp short loc_828443
loc_82843c:
dec ecx
cmp byte ptr [eax], 0
je short loc_828447
inc eax
loc_828443:
test ecx, ecx
jne short loc_82843c
loc_828447:
sub eax, dword ptr [ebp - 010h]
jmp near ptr loc_82859b
loc_82844f:
mov dword ptr [ebp - 0Ch], 8
loc_828456:
mov dword ptr [ebp - 030h], ecx
loc_828459:
test byte ptr [ebp - 8], 080h
mov dword ptr [ebp - 014h], 010h
je near ptr loc_828295
mov al, byte ptr [ebp - 030h]
add al, 051h
mov byte ptr [ebp - 01Ch], 030h
mov byte ptr [ebp - 01Bh], al
mov dword ptr [ebp - 020h], 2
jmp near ptr loc_828295
loc_828482:
test byte ptr [ebp - 8], 080h
mov dword ptr [ebp - 014h], 8
je near ptr loc_828295
or byte ptr [ebp - 7], 2
jmp near ptr loc_828295
loc_82849c:
add dword ptr [ebp + 010h], 4
test byte ptr [ebp - 8], 020h
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax - 4]
je short loc_8284b5
mov cx, word ptr [ebp - 018h]
mov word ptr [eax], cx
jmp short loc_8284ba
loc_8284b5:
mov ecx, dword ptr [ebp - 018h]
mov dword ptr [eax], ecx
loc_8284ba:
mov dword ptr [ebp - 034h], 1
jmp near ptr loc_82868d
loc_8284c6:
add dword ptr [ebp + 010h], 4
test bl, 020h
mov eax, dword ptr [ebp + 010h]
je short loc_8284e4
test bl, 040h
je short loc_8284de
movsx eax, word ptr [eax - 4]
loc_8284db:
cdq
jmp short loc_8284ee
loc_8284de:
movzx eax, word ptr [eax - 4]
jmp short loc_8284db
loc_8284e4:
test bl, 040h
mov eax, dword ptr [eax - 4]
jne short loc_8284db
xor edx, edx
loc_8284ee:
test bl, 040h
je short loc_828508
test edx, edx
jg short loc_828508
jl short loc_8284fd
test eax, eax
jae short loc_828508
loc_8284fd:
neg eax
adc edx, 0
neg edx
or byte ptr [ebp - 7], 1
loc_828508:
test dword ptr [ebp - 8], esi
mov ebx, eax
mov edi, edx
jne short loc_828513
xor edi, edi
loc_828513:
cmp dword ptr [ebp - 0Ch], 0
jge short loc_828522
mov dword ptr [ebp - 0Ch], 1
jmp short loc_828533
loc_828522:
and dword ptr [ebp - 8], 0FFFFFFF7h
mov eax, 0200h
cmp dword ptr [ebp - 0Ch], eax
jle short loc_828533
mov dword ptr [ebp - 0Ch], eax
loc_828533:
mov eax, ebx
or eax, edi
jne short loc_82853d
and dword ptr [ebp - 020h], 0
loc_82853d:
lea esi, [ebp - 055h]
loc_828540:
mov eax, dword ptr [ebp - 0Ch]
dec dword ptr [ebp - 0Ch]
test eax, eax
jg short loc_828550
mov eax, ebx
or eax, edi
je short loc_828574
loc_828550:
mov eax, dword ptr [ebp - 014h]
cdq
push edx
push eax
push edi
push ebx
call near ptr __aulldvrm
add ecx, 030h
cmp ecx, 039h
mov dword ptr [ebp - 040h], ebx
mov ebx, eax
mov edi, edx
jle short loc_82856f
add ecx, dword ptr [ebp - 030h]
loc_82856f:
mov byte ptr [esi], cl
dec esi
jmp short loc_828540
loc_828574:
lea eax, [ebp - 055h]
sub eax, esi
inc esi
test byte ptr [ebp - 7], 2
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 010h], esi
je short loc_82859e
mov ecx, esi
cmp byte ptr [ecx], 030h
jne short loc_828591
test eax, eax
jne short loc_82859e
loc_828591:
dec dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 010h]
mov byte ptr [ecx], 030h
inc eax
loc_82859b:
mov dword ptr [ebp - 014h], eax
loc_82859e:
cmp dword ptr [ebp - 034h], 0
jne near ptr loc_82868d
mov ebx, dword ptr [ebp - 8]
test bl, 040h
je short loc_8285d6
test bh, 1
je short loc_8285bb
mov byte ptr [ebp - 01Ch], 02Dh
jmp short loc_8285cf
loc_8285bb:
test bl, 1
je short loc_8285c6
mov byte ptr [ebp - 01Ch], 02Bh
jmp short loc_8285cf
loc_8285c6:
test bl, 2
je short loc_8285d6
mov byte ptr [ebp - 01Ch], 020h
loc_8285cf:
mov dword ptr [ebp - 020h], 1
loc_8285d6:
mov esi, dword ptr [ebp - 024h]
sub esi, dword ptr [ebp - 020h]
sub esi, dword ptr [ebp - 014h]
test bl, 0Ch
jne short loc_8285f5
push dword ptr [ebp + 8]
lea eax, [ebp - 018h]
push esi
push 020h
call near ptr _write_multi_char
add esp, 0Ch
loc_8285f5:
push dword ptr [ebp - 020h]
mov edi, dword ptr [ebp + 8]
lea eax, [ebp - 018h]
lea ecx, [ebp - 01Ch]
call near ptr _write_string
test bl, 8
pop ecx
je short loc_828620
test bl, 4
jne short loc_828620
push edi
push esi
push 030h
lea eax, [ebp - 018h]
call near ptr _write_multi_char
add esp, 0Ch
loc_828620:
cmp dword ptr [ebp - 028h], 0
je short loc_828667
cmp dword ptr [ebp - 014h], 0
jle short loc_828667
mov eax, dword ptr [ebp - 014h]
mov ebx, dword ptr [ebp - 010h]
mov dword ptr [ebp - 040h], eax
loc_828635:
dec dword ptr [ebp - 040h]
xor eax, eax
mov ax, word ptr [ebx]
push eax
lea eax, [ebp - 054h]
push eax
call near ptr _wctomb
inc ebx
pop ecx
inc ebx
test eax, eax
pop ecx
jle short loc_828676
mov edi, dword ptr [ebp + 8]
push eax
lea eax, [ebp - 018h]
lea ecx, [ebp - 054h]
call near ptr _write_string
cmp dword ptr [ebp - 040h], 0
pop ecx
jne short loc_828635
jmp short loc_828676
loc_828667:
push dword ptr [ebp - 014h]
mov ecx, dword ptr [ebp - 010h]
lea eax, [ebp - 018h]
call near ptr _write_string
pop ecx
loc_828676:
test byte ptr [ebp - 8], 4
je short loc_82868d
push dword ptr [ebp + 8]
lea eax, [ebp - 018h]
push esi
push 020h
call near ptr _write_multi_char
add esp, 0Ch
loc_82868d:
cmp dword ptr [ebp - 02Ch], 0
je short loc_8286a0
push dword ptr [ebp - 02Ch]
call near ptr _free
and dword ptr [ebp - 02Ch], 0
pop ecx
loc_8286a0:
mov edi, dword ptr [ebp + 0Ch]
mov bl, byte ptr [edi]
test bl, bl
db 0Fh,085h,0D3h,0F8h,0FFh,0FFh ; jne 0x827f80
loc_8286ad:
pop edi
pop esi
loc_8286af:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
mov eax, dword ptr [ebp - 018h]
pop ebx
call near ptr sub_82aad4
leave
ret
loc_8286c0:
dd offset loc_82814a
dd offset loc_827fcc
dd offset loc_827fe9
dd offset loc_828035
dd offset loc_828070
dd offset loc_828079
dd offset loc_8280b1
dd offset loc_828183
.text ends
end
