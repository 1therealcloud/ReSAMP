.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern fZero:byte
public sub_6a2470
public loc_6a24be
public loc_6a24c2
public loc_6a2500
.text segment byte public use32 'CODE'
sub_6a2470:
mov eax, dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 03ECh], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 09B0h], eax
fnstsw ax
mov byte ptr [esi + 03BAh], 016h
test ah, 041h
mov dword ptr [esi + 03F0h], ecx
mov dword ptr [esi + 03F4h], edx
mov byte ptr [esi + 03D0h], 0
jne short loc_6a24be
fld dword ptr [esp + 018h]
jmp short loc_6a24c2
loc_6a24be:
fld dword ptr [esp + 010h]
loc_6a24c2:
mov cl, byte ptr [esi + 036h]
fstp dword ptr [esi + 09A8h]
fld dword ptr [esi + 08A8h]
and cl, 7
fcomp dword ptr ds:[fZero]
or cl, 018h
mov byte ptr [esi + 036h], cl
fnstsw ax
test ah, 044h
jp short loc_6a2500
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esi + 08A8h]
add esp, 8
loc_6a2500:
or byte ptr [esi + 0428h], 010h
pop esi
ret 014h
db 090h,090h,090h,090h,090h
.text ends
end
