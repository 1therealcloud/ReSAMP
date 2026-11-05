.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern sub_65da70:near
extern unk_858ef4:byte
extern unk_858fdc:byte
extern unk_85904c:byte
public sub_6d13a0
public loc_6d1442
public loc_6d147b
public loc_6d1490
public loc_6d14a4
public loc_6d14ae
.text segment byte public use32 'CODE'
sub_6d13a0:
sub esp, 018h
push esi
mov esi, ecx
cmp dword ptr [esi + 0590h], 9
push edi
mov edi, dword ptr [esp + 024h]
jne near ptr loc_6d1442
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
sub esp, 0Ch
fmul dword ptr ds:[unk_858ef4]
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_858ef4]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 018h]
mov edx, dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858ef4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi + 08Ch]
fmul dword ptr ds:[unk_85904c]
fld st(0)
fmul dword ptr [eax + 020h]
fstp dword ptr [esp + 020h]
fld st(0)
fmul dword ptr [eax + 024h]
fstp dword ptr [esp + 024h]
fmul dword ptr [eax + 028h]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp short loc_6d147b
loc_6d1442:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esi + 014h]
fld dword ptr [eax + 034h]
fsub dword ptr [ecx + 034h]
push 0
sub esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [eax + 030h]
fsub dword ptr [ecx + 030h]
mov ecx, esi
fstp dword ptr [esp + 4]
fld dword ptr [edi + 08Ch]
fmul dword ptr ds:[unk_858fdc]
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_65da70
loc_6d147b:
mov cl, byte ptr [esi + 0488h]
xor eax, eax
test cl, cl
jbe short loc_6d14a4
lea ecx, [esi + 0464h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d1490:
cmp dword ptr [ecx], 0
je short loc_6d14ae
movzx edx, byte ptr [esi + 0488h]
inc eax
add ecx, 4
cmp eax, edx
jl short loc_6d1490
loc_6d14a4:
xor al, al
pop edi
pop esi
add esp, 018h
ret 4
loc_6d14ae:
lea eax, [esi + eax*4 + 0464h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
inc byte ptr [esi + 0484h]
pop edi
mov al, 1
pop esi
add esp, 018h
ret 4
db 090h
.text ends
end
