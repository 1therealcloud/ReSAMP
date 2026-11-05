.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern fMinusOne:byte
extern fZero:byte
extern unk_858b1c:byte
public sub_645cb0
public loc_645cdb
public loc_645cdd
public loc_645d22
public loc_645e2d
public loc_645e2f
public loc_645e30
.text segment byte public use32 'CODE'
sub_645cb0:
mov eax, dword ptr [ecx + 010h]
sub esp, 018h
test eax, eax
je near ptr loc_645e30
mov edx, dword ptr [eax + 0590h]
test edx, edx
jne near ptr loc_645e30
mov ecx, dword ptr [ecx + 020h]
xor dl, dl
cmp ecx, 0Ah
je short loc_645cdb
cmp ecx, 0Bh
jne short loc_645cdd
loc_645cdb:
mov dl, 1
loc_645cdd:
test dl, dl
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], eax
je short loc_645d22
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[fMinusOne]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 8]
loc_645d22:
push esi
mov esi, dword ptr [esp + 020h]
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
call near ptr CPlaceable__getTopVector
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 8]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [eax]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_645e2d
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp near ptr loc_645e2f
lea edx, [esp + 010h]
push edx
mov ecx, esi
call near ptr CPlaceable__getTopVector
lea eax, [esp + 010h]
push eax
mov ecx, esi
call near ptr CPlaceable__getTopVector
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 8]
mov ecx, dword ptr [esp + 4]
fld dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [eax]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
faddp st(1), st(0)
lea ecx, [esp + 4]
fld dword ptr [esp + 4]
push ecx
mov ecx, esi
fmul st(0), st(1)
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
call near ptr CPlaceable__getTopVector
fld dword ptr [eax]
push 0
fsub dword ptr [esp + 014h]
push 0
fld dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
fxch st(1)
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
push edx
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [esi + 055Ch]
add esp, 014h
fstp dword ptr [esi + 0558h]
pop esi
add esp, 018h
ret 4
loc_645e2d:
fstp st(0)
loc_645e2f:
pop esi
loc_645e30:
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
