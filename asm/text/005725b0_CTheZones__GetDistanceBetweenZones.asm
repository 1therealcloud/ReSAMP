.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public CTheZones__GetDistanceBetweenZones
public loc_5725e7
public loc_572604
public loc_572608
public loc_57263a
public loc_572659
.text segment byte public use32 'CODE'
CTheZones__GetDistanceBetweenZones:
push ecx
mov eax, dword ptr [esp + 8]
fld dword ptr ds:[fZero]
mov ecx, dword ptr [esp + 0Ch]
mov dx, word ptr [eax + 010h]
push esi
mov si, word ptr [ecx + 016h]
cmp dx, si
mov dword ptr [esp + 4], 0
jle short loc_5725e7
movsx esi, si
movsx edx, dx
sub edx, esi
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
jmp short loc_572604
loc_5725e7:
mov dx, word ptr [eax + 016h]
mov si, word ptr [ecx + 010h]
cmp dx, si
jge short loc_572608
movsx esi, si
movsx edx, dx
sub esi, edx
mov dword ptr [esp + 0Ch], esi
fild dword ptr [esp + 0Ch]
loc_572604:
fstp dword ptr [esp + 4]
loc_572608:
mov dx, word ptr [eax + 012h]
mov si, word ptr [ecx + 018h]
cmp dx, si
jle short loc_57263a
movsx eax, si
fstp st(0)
movsx ecx, dx
sub ecx, eax
mov dword ptr [esp + 0Ch], ecx
pop esi
fild dword ptr [esp + 8]
fld st(0)
fmulp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fsqrt
pop ecx
ret
loc_57263a:
mov ax, word ptr [eax + 018h]
mov cx, word ptr [ecx + 012h]
cmp ax, cx
jge short loc_572659
movsx edx, cx
fstp st(0)
movsx eax, ax
sub edx, eax
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
loc_572659:
fld st(0)
pop esi
fmulp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fsqrt
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
