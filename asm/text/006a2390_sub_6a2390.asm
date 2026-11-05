.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _twoPi:byte
extern fZero:byte
public sub_6a2390
public loc_6a2430
public loc_6a2449
.text segment byte public use32 'CODE'
sub_6a2390:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
fld dword ptr [esi + 08A8h]
mov ecx, dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
mov dword ptr [esi + 03ECh], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 03F4h], edx
mov dl, byte ptr [esi + 036h]
mov dword ptr [esi + 09B0h], eax
fnstsw ax
and dl, 7
mov dword ptr [esi + 03F0h], ecx
mov ecx, dword ptr [esp + 018h]
or dl, 018h
test ah, 044h
mov byte ptr [esi + 03BAh], 014h
mov byte ptr [esi + 03D0h], 064h
mov dword ptr [esi + 09A8h], ecx
mov byte ptr [esi + 036h], dl
jp short loc_6a2449
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fadd dword ptr ds:[_Pi]
add esp, 8
fst dword ptr [esi + 08A8h]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_6a2449
fld dword ptr [esi + 08A8h]
jmp short loc_6a2430
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a2430:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_6a2430
fstp dword ptr [esi + 08A8h]
loc_6a2449:
pop esi
ret 014h
db 090h,090h,090h
.text ends
end
