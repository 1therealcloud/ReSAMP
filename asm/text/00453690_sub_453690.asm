.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __chkstk:near
extern __ftol2:near
extern _floor:near
extern _sub_453000:near
extern _sub_453320:near
extern fZero:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858cb0:byte
extern unk_859030:byte
extern unk_8594e8:byte
extern unk_859ad8:byte
extern unk_859adc:byte
public _sub_453690
public loc_4536e7
public loc_45370b
public loc_45372f
public loc_45373c
public loc_453745
public loc_453861
public loc_453870
public loc_453872
public loc_4538a6
public loc_4538b4
public loc_4538fc
public loc_453904
public loc_45394a
public loc_45394c
public loc_453993
public loc_453998
public loc_4539e1
public loc_4539e9
public loc_453a00
public loc_453a12
public loc_453a54
public loc_453a65
public loc_453a70
public loc_453ae0
public loc_453af2
public loc_453b35
public loc_453b53
public loc_453b8d
public loc_453bab
public loc_453bc4
public loc_453bdc
public loc_453be7
public loc_453bf9
public loc_453c20
public loc_453c57
public loc_453c79
public loc_453c97
public loc_453cb3
public loc_453cd8
public loc_453cfe
public loc_453d22
public loc_453d45
public loc_453db2
public loc_453dbf
.text segment byte public use32 'CODE'
_sub_453690:
mov eax, 07E40h
call near ptr __chkstk
fld dword ptr [esp + 07E54h]
fsub dword ptr [esp + 07E48h]
mov eax, dword ptr [esp + 07E64h]
fld dword ptr [esp + 07E58h]
mov word ptr [eax], 0
fsub dword ptr [esp + 07E4Ch]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 07E5Ch]
fsub dword ptr [esp + 07E50h]
fstp dword ptr [esp + 0Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4536e7
fchs
loc_4536e7:
fcomp dword ptr ds:[unk_859adc]
fnstsw ax
test ah, 041h
je short loc_45373c
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_45370b
fchs
loc_45370b:
fcomp dword ptr ds:[unk_859adc]
fnstsw ax
test ah, 041h
je short loc_45373c
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_45372f
fchs
loc_45372f:
fcomp dword ptr ds:[unk_859adc]
fnstsw ax
test ah, 041h
jne short loc_453745
loc_45373c:
xor al, al
add esp, 07E40h
ret
loc_453745:
fld dword ptr [esp + 07E54h]
push ebx
fadd dword ptr [esp + 07E4Ch]
push ebp
fld dword ptr [esp + 07E60h]
push esi
fadd dword ptr [esp + 07E58h]
push edi
fld dword ptr [esp + 07E6Ch]
fadd dword ptr [esp + 07E60h]
fstp dword ptr [esp + 044h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_859030]
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
fxch st(1)
mov dword ptr [esp + 02Ch], ecx
fsub dword ptr ds:[unk_859030]
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_859ad8]
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 034h], eax
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 018h]
fadd dword ptr ds:[unk_859ad8]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 07E58h]
fsub dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8594e8]
call near ptr __ftol2
fld dword ptr [esp + 07E5Ch]
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8594e8]
mov esi, eax
mov dword ptr [esp + 048h], esi
call near ptr __ftol2
fld dword ptr [esp + 07E64h]
fsub dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8594e8]
mov ebx, eax
mov dword ptr [esp + 04Ch], ebx
call near ptr __ftol2
fld dword ptr [esp + 07E68h]
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8594e8]
mov edi, eax
mov dword ptr [esp + 038h], edi
call near ptr __ftol2
cmp si, di
mov dword ptr [esp + 024h], eax
jne short loc_453861
cmp bx, ax
je near ptr loc_453dbf
loc_453861:
xor edx, edx
lea eax, [esp + 01A54h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_453870:
xor ecx, ecx
loc_453872:
mov byte ptr [eax - 2], cl
mov byte ptr [eax - 4], 0
mov word ptr [eax], 07FFFh
mov byte ptr [eax - 3], dl
inc ecx
add eax, 010h
cmp cx, 028h
jl short loc_453872
inc edx
cmp dx, 028h
jl short loc_453870
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_4538a6
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_4538b4
loc_4538a6:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_4538b4:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_4538fc
fld dword ptr [esp + 010h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 020h], eax
jmp short loc_453904
loc_4538fc:
mov dword ptr [esp + 020h], 0
loc_453904:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_45394a
fld dword ptr [esp + 010h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_45394c
loc_45394a:
xor esi, esi
loc_45394c:
fld dword ptr [esp + 03Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_453993
fld dword ptr [esp + 010h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_453998
loc_453993:
mov ebx, 077h
loc_453998:
fld dword ptr [esp + 040h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_4539e1
fld dword ptr [esp + 010h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_4539e9
loc_4539e1:
mov dword ptr [esp + 010h], 077h
loc_4539e9:
cmp byte ptr [esp + 07E54h], 1
je short loc_453a65
cmp esi, dword ptr [esp + 010h]
mov dword ptr [esp + 028h], esi
jg short loc_453a65
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_453a00:
mov esi, dword ptr [esp + 020h]
cmp esi, ebx
jg short loc_453a54
mov ebp, dword ptr [esp + 028h]
and ebp, 0Fh
shl ebp, 4
loc_453a12:
mov eax, esi
and eax, 0Fh
add eax, ebp
lea ecx, [esp + 02Ch]
push ecx
lea edi, [eax + eax*2]
lea edx, [esp + 01A54h]
push edx
lea edi, [edi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edi
call near ptr _sub_453320
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 01A60h]
push ecx
add edi, 8
push edi
call near ptr _sub_453320
add esp, 018h
inc esi
cmp esi, ebx
jle short loc_453a12
loc_453a54:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 028h], eax
jle short loc_453a00
loc_453a65:
lea eax, [esp + 05Ch]
mov ecx, 01A0h
mov edi, edi
loc_453a70:
xor ebp, ebp
mov dword ptr [eax - 4], ebp
mov dword ptr [eax], ebp
add eax, 010h
dec ecx
jne short loc_453a70
movsx eax, word ptr [esp + 048h]
lea edx, [eax + eax*4]
movsx eax, word ptr [esp + 04Ch]
lea ebx, [eax + edx*8]
movsx eax, word ptr [esp + 038h]
movsx edx, word ptr [esp + 024h]
lea ecx, [eax + eax*4]
lea eax, [edx + ecx*8]
shl ebx, 4
shl eax, 4
lea ecx, [esp + eax*1 + 01A50h]
mov byte ptr [ecx], 0
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 058h], ecx
lea ecx, [esp + 050h]
lea ebx, [esp + ebx*1 + 01A50h]
mov word ptr [esp + eax*1 + 01A54h], bp
mov dword ptr [esp + eax*1 + 01A58h], ebp
mov dword ptr [esp + eax*1 + 01A5Ch], ecx
mov edi, 5
jmp short loc_453ae0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_453ae0:
movsx edx, bp
shl edx, 4
mov esi, dword ptr [esp + edx*1 + 058h]
test esi, esi
je near ptr loc_453be7
loc_453af2:
cmp esi, ebx
je near ptr loc_453bf9
mov al, byte ptr [esi + 1]
test al, al
jle short loc_453b53
lea eax, [esp + 050h]
push eax
lea ecx, [esi - 0280h]
push edi
push ecx
call near ptr _sub_453000
mov al, byte ptr [esi + 2]
add esp, 0Ch
test al, al
jle short loc_453b35
lea edx, [esp + 050h]
push edx
lea eax, [edi + 2]
push eax
lea ecx, [esi - 0290h]
push ecx
call near ptr _sub_453000
add esp, 0Ch
loc_453b35:
cmp byte ptr [esi + 2], 027h
jge short loc_453b53
lea edx, [esp + 050h]
push edx
lea eax, [edi + 2]
push eax
lea ecx, [esi - 0270h]
push ecx
call near ptr _sub_453000
add esp, 0Ch
loc_453b53:
cmp byte ptr [esi + 1], 027h
jge short loc_453bab
lea edx, [esp + 050h]
push edx
lea eax, [esi + 0280h]
push edi
push eax
call near ptr _sub_453000
mov al, byte ptr [esi + 2]
add esp, 0Ch
test al, al
jle short loc_453b8d
lea ecx, [esp + 050h]
push ecx
lea edx, [edi + 2]
push edx
lea eax, [esi + 0270h]
push eax
call near ptr _sub_453000
add esp, 0Ch
loc_453b8d:
cmp byte ptr [esi + 2], 027h
jge short loc_453bab
lea ecx, [esp + 050h]
push ecx
lea edx, [edi + 2]
push edx
lea eax, [esi + 0290h]
push eax
call near ptr _sub_453000
add esp, 0Ch
loc_453bab:
mov al, byte ptr [esi + 2]
test al, al
jle short loc_453bc4
lea ecx, [esp + 050h]
push ecx
lea edx, [esi - 010h]
push edi
push edx
call near ptr _sub_453000
add esp, 0Ch
loc_453bc4:
cmp byte ptr [esi + 2], 027h
jge short loc_453bdc
lea eax, [esp + 050h]
push eax
lea ecx, [esi + 010h]
push edi
push ecx
call near ptr _sub_453000
add esp, 0Ch
loc_453bdc:
mov esi, dword ptr [esi + 8]
test esi, esi
jne near ptr loc_453af2
loc_453be7:
cmp di, 01A3h
je near ptr loc_453dbf
inc ebp
inc edi
jmp near ptr loc_453ae0
loc_453bf9:
cmp ebx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 07E74h]
mov eax, ebx
mov word ptr [esi], 0
je near ptr loc_453db2
mov edi, dword ptr [esp + 07E70h]
jmp short loc_453c20
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_453c20:
mov dx, word ptr [esi]
cmp dx, word ptr [esp + 07E78h]
jge near ptr loc_453db2
mov dl, byte ptr [eax + 1]
xor ecx, ecx
test dl, dl
jle short loc_453c57
movsx ebx, word ptr [eax - 027Ch]
movsx ebp, word ptr [eax + 4]
add ebx, 5
cmp ebx, ebp
jne short loc_453c57
lea ecx, [eax - 0280h]
jmp near ptr loc_453d45
loc_453c57:
cmp dl, 027h
jge short loc_453c79
movsx edx, word ptr [eax + 0284h]
movsx ebx, word ptr [eax + 4]
add edx, 5
cmp edx, ebx
jne short loc_453c79
lea ecx, [eax + 0280h]
jmp near ptr loc_453d45
loc_453c79:
mov dl, byte ptr [eax + 2]
test dl, dl
jle short loc_453c97
movsx ebx, word ptr [eax - 0Ch]
movsx ebp, word ptr [eax + 4]
add ebx, 5
cmp ebx, ebp
jne short loc_453c97
lea ecx, [eax - 010h]
jmp near ptr loc_453d45
loc_453c97:
cmp dl, 027h
jge short loc_453cb3
movsx ebx, word ptr [eax + 014h]
movsx ebp, word ptr [eax + 4]
add ebx, 5
cmp ebx, ebp
jne short loc_453cb3
lea ecx, [eax + 010h]
jmp near ptr loc_453d45
loc_453cb3:
mov bl, byte ptr [eax + 1]
test bl, bl
jle short loc_453cfe
test dl, dl
jle short loc_453cd8
movsx ebx, word ptr [eax - 028Ch]
movsx ebp, word ptr [eax + 4]
add ebx, 7
cmp ebx, ebp
jne short loc_453cd8
lea ecx, [eax - 0290h]
jmp short loc_453d45
loc_453cd8:
mov bl, byte ptr [eax + 1]
test bl, bl
jle short loc_453cfe
cmp dl, 027h
jge short loc_453cfe
movsx ebx, word ptr [eax - 026Ch]
movsx ebp, word ptr [eax + 4]
add ebx, 7
cmp ebx, ebp
jne short loc_453cfe
lea ecx, [eax - 0270h]
jmp short loc_453d45
loc_453cfe:
cmp byte ptr [eax + 1], 027h
jge short loc_453d45
test dl, dl
jle short loc_453d22
movsx ebx, word ptr [eax + 0274h]
movsx ebp, word ptr [eax + 4]
add ebx, 7
cmp ebx, ebp
jne short loc_453d22
lea ecx, [eax + 0270h]
jmp short loc_453d45
loc_453d22:
cmp byte ptr [eax + 1], 027h
jge short loc_453d45
cmp dl, 027h
jge short loc_453d45
movsx edx, word ptr [eax + 0294h]
movsx ebx, word ptr [eax + 4]
add edx, 7
cmp edx, ebx
jne short loc_453d45
lea ecx, [eax + 0290h]
loc_453d45:
movsx edx, word ptr [esi]
mov ebx, dword ptr [esp + 014h]
lea edx, [edx + edx*2]
lea edx, [edi + edx*4]
mov dword ptr [edx], ebx
mov ebx, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], ebx
movsx ebx, byte ptr [ecx + 1]
movsx edx, word ptr [esi]
mov dword ptr [esp + 024h], ebx
lea edx, [edx + edx*2]
lea edx, [edi + edx*4]
fild dword ptr [esp + 024h]
mov eax, ecx
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr [edx]
fstp dword ptr [edx]
movsx ebx, byte ptr [ecx + 2]
movsx edx, word ptr [esi]
mov dword ptr [esp + 024h], ebx
lea edx, [edx + edx*2]
lea edx, [edi + edx*4 + 4]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr [edx]
fstp dword ptr [edx]
mov edx, dword ptr [esp + 020h]
inc word ptr [esi]
cmp ecx, edx
jne near ptr loc_453c20
loc_453db2:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 07E40h
ret
loc_453dbf:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 07E40h
ret
db 090h,090h,090h,090h
.text ends
end
