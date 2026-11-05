.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c98:byte
extern unk_858fb0:byte
public sub_426970
public loc_426998
public loc_4269ad
public loc_4269bb
public loc_4269c8
public loc_4269db
public loc_4269e5
public loc_426a70
public loc_426a83
public loc_426a90
public loc_426aa3
public loc_426ab2
public loc_426af0
public loc_426b05
public loc_426b20
public loc_426b33
public loc_426b40
public loc_426b53
public loc_426b62
public loc_426b90
public loc_426bab
public loc_426bad
.text segment byte public use32 'CODE'
sub_426970:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 014h]
cmp byte ptr [ebx + 03BAh], 3
push edi
mov edi, dword ptr [esp + 014h]
jne short loc_426998
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je near ptr loc_426bad
loc_426998:
cmp byte ptr [ebx + 03BAh], 037h
jne short loc_4269ad
cmp edi, dword ptr [ebx + 041Ch]
je near ptr loc_426bad
loc_4269ad:
mov eax, dword ptr [edi + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_4269bb
lea esi, [edi + 4]
loc_4269bb:
mov edx, dword ptr [ebx + 014h]
test edx, edx
lea ecx, [edx + 030h]
jne short loc_4269c8
lea ecx, [ebx + 4]
loc_4269c8:
test eax, eax
fld dword ptr [esi]
fsub dword ptr [ecx]
pop esi
lea ecx, [eax + 030h]
fstp dword ptr [esp + 0Ch]
jne short loc_4269db
lea ecx, [edi + 4]
loc_4269db:
test edx, edx
lea eax, [edx + 030h]
jne short loc_4269e5
lea eax, [ebx + 4]
loc_4269e5:
fld dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 0Ch]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
push ecx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
add esp, 8
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_426bab
movsx edx, word ptr [ebx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
fld dword ptr [ecx + 0Ch]
mov ecx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858fb0]
fadd dword ptr ds:[unk_858c98]
fdiv st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 8]
fsub dword ptr [ecx]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_426a83
jmp short loc_426a70
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_426a70:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_426a70
loc_426a83:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_426aa3
loc_426a90:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_426a90
loc_426aa3:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_426ab2
fchs
loc_426ab2:
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_426b05
fld dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fst dword ptr [ecx]
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_426b05
fld dword ptr [ecx]
jmp short loc_426af0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_426af0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_426af0
fstp dword ptr [ecx]
loc_426b05:
fld dword ptr [esp + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [ecx]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_426b33
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_426b20:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_426b20
loc_426b33:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_426b53
loc_426b40:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_426b40
loc_426b53:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_426b62
fchs
loc_426b62:
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_426bad
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 8]
fst dword ptr [ecx]
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_426bad
fld dword ptr [ecx]
jmp short loc_426b90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_426b90:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_426b90
pop edi
fstp dword ptr [ecx]
pop ebx
add esp, 8
ret
loc_426bab:
fstp st(0)
loc_426bad:
pop edi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
