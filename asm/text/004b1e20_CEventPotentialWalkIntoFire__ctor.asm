.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vt__CEventPotentialWalkIntoFire:byte
extern fOne:byte
extern unk_858ca0:byte
extern unk_858f9c:byte
public CEventPotentialWalkIntoFire__ctor
public loc_4b1e8e
public loc_4b1eb7
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoFire__ctor:
mov edx, dword ptr [esp + 4]
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fOne]
xor eax, eax
mov dword ptr [ecx + 4], eax
mov byte ptr [ecx + 8], al
push esi
mov byte ptr [ecx + 0Ch], 1
mov word ptr [ecx + 0Eh], 0C8h
mov word ptr [ecx + 010h], 0FFFFh
mov dword ptr [ecx], offset __vt__CEventPotentialWalkIntoFire
mov esi, dword ptr [edx]
lea eax, [ecx + 014h]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 020h], eax
fnstsw ax
mov dword ptr [ecx + 028h], edx
test ah, 5
pop esi
jp short loc_4b1e8e
mov dword ptr [ecx + 024h], 03F333333h
fld dword ptr [ecx + 024h]
fadd dword ptr ds:[unk_858f9c]
mov eax, ecx
fstp dword ptr [ecx + 024h]
ret 0Ch
loc_4b1e8e:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_4b1eb7
mov dword ptr [ecx + 024h], 03F800000h
fld dword ptr [ecx + 024h]
fadd dword ptr ds:[unk_858f9c]
mov eax, ecx
fstp dword ptr [ecx + 024h]
ret 0Ch
loc_4b1eb7:
mov dword ptr [ecx + 024h], 03FC00000h
fld dword ptr [ecx + 024h]
fadd dword ptr ds:[unk_858f9c]
mov eax, ecx
fstp dword ptr [ecx + 024h]
ret 0Ch
db 090h
.text ends
end
