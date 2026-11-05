.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld7PlayersE:byte
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern fZero:byte
public _ZN10CGameLogic29StopPlayerMovingFromDirectionEi7CVector
public loc_4412b9
public loc_4412d7
public loc_4412f0
public loc_44136e
public loc_441370
public loc_441384
.text segment byte public use32 'CODE'
_ZN10CGameLogic29StopPlayerMovingFromDirectionEi7CVector:
mov eax, dword ptr [esp + 4]
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 046Ch]
sub esp, 018h
test ch, 1
push esi
je short loc_4412b9
mov esi, dword ptr [eax + 058Ch]
test esi, esi
jne short loc_4412d7
loc_4412b9:
test byte ptr [eax + 046Ch], 1
mov esi, eax
jne short loc_4412d7
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
je near ptr loc_441384
loc_4412d7:
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4412f0
mov dword ptr [esp + 02Ch], 0
loc_4412f0:
fld dword ptr [esp + 028h]
lea ecx, [esi + 044h]
mov edx, ecx
mov eax, dword ptr [edx]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 8], eax
fmul dword ptr [esp + 8]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 0Ch], edx
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_44136e
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fmul st(0), st(2)
fxch st(2)
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fsub st(0), st(2)
fstp dword ptr [esp + 8]
fstp st(1)
fstp st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
jmp short loc_441370
loc_44136e:
fstp st(0)
loc_441370:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
loc_441384:
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
