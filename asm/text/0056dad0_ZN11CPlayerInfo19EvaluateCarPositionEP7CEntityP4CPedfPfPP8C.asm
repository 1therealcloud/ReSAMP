.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_8594f0:byte
public _ZN11CPlayerInfo19EvaluateCarPositionEP7CEntityP4CPedfPfPP8CVehicle
public loc_56daff
public loc_56db0d
public loc_56db17
public loc_56db21
public loc_56db50
public loc_56db63
public loc_56db70
public loc_56db83
public loc_56db92
public loc_56dbc7
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo19EvaluateCarPositionEP7CEntityP4CPedfPfPP8CVehicle:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
mov eax, dword ptr [ebx + 014h]
add esp, 8
test eax, eax
lea ebp, [eax + 030h]
jne short loc_56daff
lea ebp, [ebx + 4]
loc_56daff:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
push edi
lea edi, [ecx + 030h]
jne short loc_56db0d
lea edi, [esi + 4]
loc_56db0d:
test eax, eax
lea edx, [eax + 030h]
jne short loc_56db17
lea edx, [ebx + 4]
loc_56db17:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_56db21
lea eax, [esi + 4]
loc_56db21:
fld dword ptr [ebp + 4]
sub esp, 8
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [edx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsubr dword ptr [esp + 020h]
add esp, 8
pop edi
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_56db63
nop
loc_56db50:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_56db50
loc_56db63:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_56db83
loc_56db70:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_56db70
loc_56db83:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_56db92
fchs
loc_56db92:
fmul dword ptr ds:[unk_8594f0]
mov ecx, dword ptr [esp + 01Ch]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[unk_85862c]
fsub dword ptr [esp + 018h]
fmulp st(1), st(0)
fld st(0)
fcomp dword ptr [ecx]
fnstsw ax
test ah, 1
jne short loc_56dbc7
mov eax, dword ptr [esp + 020h]
fstp dword ptr [ecx]
pop esi
pop ebp
mov dword ptr [eax], ebx
pop ebx
ret 014h
loc_56dbc7:
pop esi
fstp st(0)
pop ebp
pop ebx
ret 014h
db 090h
.text ends
end
