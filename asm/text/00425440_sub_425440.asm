.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialGetRunOver__ctor:near
extern CEventPotentialGetRunOver__dtor:near
extern CPlaceable__getTopVector:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern __fabs:near
extern _eh_handler_425440:near
extern fOne:byte
extern fZero:byte
extern sub_412a80:near
extern sub_421050:near
extern unk_858a48:byte
extern unk_858b3c:byte
extern unk_858b40:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858ce4:byte
extern unk_858d04:byte
extern unk_858f9c:byte
extern unk_858fa0:byte
extern unk_858fa4:byte
extern unk_858fa8:byte
extern unk_86c8cc:byte
extern unk_b7ce70:byte
public sub_425440
public loc_4254e2
public loc_4254f2
public loc_4254f7
public loc_425522
public loc_425530
public loc_425563
public loc_425566
public loc_4255df
public loc_4255fd
public loc_425608
public loc_42560f
public loc_425616
public loc_425638
public loc_425662
public loc_42568e
public loc_4256ac
public loc_425703
public loc_42572a
public loc_42578e
public loc_4257e3
public loc_4257eb
public loc_4257ef
public loc_425817
public loc_425830
public loc_425834
public loc_425841
public loc_425855
public loc_42586e
public loc_425872
public loc_42589a
public loc_4258b3
public loc_4258b7
public loc_4258c4
public loc_4258fc
public loc_425926
public loc_425962
public loc_42596e
public loc_425971
public loc_4259d1
public loc_425a0a
public loc_425a22
public loc_425af4
public loc_425b04
public loc_425b13
.text segment byte public use32 'CODE'
sub_425440:
push -1
push offset _eh_handler_425440
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 090h
push esi
mov esi, dword ptr [esp + 0A8h]
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 0Ch]
mov eax, dword ptr [esi + 014h]
push 0
push -1
fld dword ptr [eax + 018h]
mov dword ptr [esp + 024h], ecx
fmul dword ptr [esi + 04Ch]
fld dword ptr [eax + 014h]
fmul dword ptr [esi + 048h]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858a48]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 01Ch]
fabs
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 044h]
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_4254f2
mov eax, dword ptr [esi + 0590h]
cmp eax, 6
je short loc_4254f2
cmp eax, 4
je short loc_4254f2
cmp eax, 3
je short loc_4254f2
mov al, byte ptr [esi + 03B9h]
test al, al
je short loc_4254e2
cmp al, 6
jne short loc_4254f2
loc_4254e2:
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 018h
mov byte ptr [esp + 7], 0
jne short loc_4254f7
loc_4254f2:
mov byte ptr [esp + 7], 1
loc_4254f7:
mov eax, dword ptr [esp + 0A4h]
mov ecx, dword ptr [eax]
test ecx, ecx
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
mov dword ptr [esp + 020h], eax
je near ptr loc_425b13
push ebx
push ebp
push edi
jmp short loc_425530
loc_425522:
mov ecx, dword ptr [esp + 040h]
jmp short loc_425530
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_425530:
mov ebx, dword ptr [ecx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ebx + 02Ch], ax
mov ecx, dword ptr [ecx + 4]
mov dword ptr [esp + 040h], ecx
je near ptr loc_425b04
test byte ptr [ebx + 01Ch], 1
je near ptr loc_425b04
mov word ptr [ebx + 02Ch], ax
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_425563
add eax, 030h
jmp short loc_425566
loc_425563:
lea eax, [ebx + 4]
loc_425566:
mov edi, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 030h], edi
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 0B8h]
mov dword ptr [esp + 034h], ebp
mov dword ptr [esp + 038h], edx
fnstsw ax
test ah, 041h
jne near ptr loc_425b04
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 0C0h]
fnstsw ax
test ah, 5
jp near ptr loc_425b04
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 0BCh]
fnstsw ax
test ah, 041h
jne near ptr loc_425b04
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 0C4h]
fnstsw ax
test ah, 5
jp near ptr loc_425b04
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_4255df
lea eax, [esi + 4]
loc_4255df:
fld dword ptr [esp + 038h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_425608
test ecx, ecx
jne short loc_4255fd
lea eax, [esi + 4]
loc_4255fd:
fld dword ptr [esp + 038h]
fsub dword ptr [eax + 8]
fchs
jmp short loc_425616
loc_425608:
test ecx, ecx
jne short loc_42560f
lea eax, [esi + 4]
loc_42560f:
fld dword ptr [esp + 038h]
fsub dword ptr [eax + 8]
loc_425616:
fcomp dword ptr ds:[unk_858b44]
fnstsw ax
test ah, 5
jp near ptr loc_425b04
test ecx, ecx
lea edx, [ecx + 030h]
jne near ptr loc_4257e3
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_425638:
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push ebp
push edi
mov edi, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 010h]
push edi
push ecx
push edx
push eax
call near ptr sub_412a80
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esi + 014h]
add esp, 018h
test eax, eax
lea edi, [eax + 030h]
jne short loc_425662
lea edi, [esi + 4]
loc_425662:
lea ecx, [esp + 088h]
push ecx
mov ecx, esi
call near ptr CPlaceable__getTopVector
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fsubr dword ptr [esp + 038h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42568e
fchs
loc_42568e:
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp near ptr loc_425b04
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_4256ac
lea ecx, [esi + 4]
loc_4256ac:
fld dword ptr [esp + 038h]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 034h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 030h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 03Ch]
fmul dword ptr [eax + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [eax + 010h]
mov al, byte ptr [esi + 03B9h]
test al, al
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
je short loc_425703
cmp al, 4
je short loc_425703
cmp al, 1
je short loc_425703
cmp al, 6
jne near ptr loc_425926
loc_425703:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebx, eax
jne short loc_42572a
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
cmp dword ptr [edx + unk_b7ce70], esi
je near ptr loc_425926
loc_42572a:
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_425926
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 02Ch]
fst dword ptr [esp + 024h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp near ptr loc_425926
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [eax]
mov eax, dword ptr [esi + 0590h]
cmp eax, 9
faddp st(1), st(0)
fabs
jne short loc_42578e
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858fa8]
fstp dword ptr [esp + 028h]
loc_42578e:
fld dword ptr [esp + 028h]
fadd dword ptr ds:[unk_858b8c]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jp near ptr loc_425926
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858ce4]
fnstsw ax
test ah, 5
jp near ptr loc_425926
fld dword ptr [esp + 024h]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4257eb
fld dword ptr ds:[fZero]
jmp short loc_4257ef
loc_4257e3:
lea eax, [ecx + 030h]
jmp near ptr loc_425638
loc_4257eb:
fld dword ptr [esp + 014h]
loc_4257ef:
fld dword ptr ds:[unk_858fa4]
fmul st(0), st(1)
fmul dword ptr [esp + 0CCh]
fld dword ptr ds:[fOne]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_425817
fld dword ptr ds:[fOne]
jmp short loc_425841
loc_425817:
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_425830
fld dword ptr ds:[fZero]
jmp short loc_425834
loc_425830:
fld dword ptr [esp + 014h]
loc_425834:
fmul dword ptr ds:[unk_858fa4]
fmul dword ptr [esp + 0CCh]
loc_425841:
mov ecx, dword ptr [esp + 0C8h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_425855
fld dword ptr [ecx]
jmp short loc_4258c4
loc_425855:
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_42586e
fld dword ptr ds:[fZero]
jmp short loc_425872
loc_42586e:
fld dword ptr [esp + 014h]
loc_425872:
fld dword ptr ds:[unk_858fa4]
fmul st(0), st(1)
fmul dword ptr [esp + 0CCh]
fld dword ptr ds:[fOne]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_42589a
fld dword ptr ds:[fOne]
jmp short loc_4258c4
loc_42589a:
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4258b3
fld dword ptr ds:[fZero]
jmp short loc_4258b7
loc_4258b3:
fld dword ptr [esp + 014h]
loc_4258b7:
fmul dword ptr ds:[unk_858fa4]
fmul dword ptr [esp + 0CCh]
loc_4258c4:
fstp dword ptr [ecx]
mov al, byte ptr [esi + 03DBh]
fld dword ptr [esp + 024h]
or al, 2
fcomp dword ptr ds:[unk_858b90]
mov byte ptr [esi + 03DBh], al
fnstsw ax
test ah, 5
jp short loc_4258fc
mov byte ptr [esi + 03BBh], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0FA0h
mov dword ptr [esi + 03BCh], eax
loc_4258fc:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858fa0]
fnstsw ax
test ah, 5
jp short loc_425926
mov byte ptr [esi + 03BBh], 018h
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 0FA0h
mov dword ptr [esi + 03BCh], ecx
loc_425926:
mov dl, byte ptr [ebx + 036h]
and dl, 7
cmp dl, 3
jne near ptr loc_425b04
push 0
or edi, 0FFFFFFFFh
push edi
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne near ptr loc_4259d1
mov eax, dword ptr [esi + 0514h]
test eax, eax
je short loc_4259d1
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_425962
lea ecx, [esi + 4]
loc_425962:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_42596e
add eax, 030h
jmp short loc_425971
loc_42596e:
lea eax, [ebx + 4]
loc_425971:
push ecx
push eax
lea eax, [esp + 09Ch]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858d04]
fnstsw ax
test ah, 5
jp short loc_4259d1
push esi
lea ecx, [esp + 074h]
call near ptr CEventPotentialGetRunOver__ctor
mov eax, dword ptr [ebx + 047Ch]
push 0
lea ecx, [esp + 074h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0B0h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 070h]
mov dword ptr [esp + 0A8h], edi
call near ptr CEventPotentialGetRunOver__dtor
loc_4259d1:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_425b04
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_425b04
fld dword ptr [esp + 018h]
mov ecx, edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_425a0a
mov ecx, 1
loc_425a0a:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
mov eax, edi
jnp short loc_425a22
mov eax, 1
loc_425a22:
cmp ecx, eax
jne near ptr loc_425b04
fld dword ptr [esp + 018h]
fabs
fst dword ptr [esp + 018h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_425b04
mov edx, dword ptr [esp + 020h]
push edx
call near ptr __fabs
fcomp dword ptr ds:[unk_86c8cc]
add esp, 4
fnstsw ax
test ah, 041h
jne near ptr loc_425b04
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 5
jp near ptr loc_425b04
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [eax]
faddp st(1), st(0)
fabs
fld dword ptr [esp + 028h]
fadd dword ptr ds:[unk_858f9c]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jp short loc_425b04
push esi
lea ecx, [esp + 05Ch]
call near ptr CEventPotentialGetRunOver__ctor
mov eax, dword ptr [ebx + 047Ch]
push 0
lea ecx, [esp + 05Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0B0h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_425af4
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_425af4
mov ecx, dword ptr [ebx + 047Ch]
push 2
call near ptr sub_421050
loc_425af4:
lea ecx, [esp + 058h]
mov dword ptr [esp + 0A8h], edi
call near ptr CEventPotentialGetRunOver__dtor
loc_425b04:
mov eax, dword ptr [esp + 040h]
test eax, eax
jne near ptr loc_425522
pop edi
pop ebp
pop ebx
loc_425b13:
mov ecx, dword ptr [esp + 094h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 09Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
