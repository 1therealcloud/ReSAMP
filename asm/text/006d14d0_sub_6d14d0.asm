.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern sub_65da70:near
extern sub_6d13a0:near
extern unk_858ef4:byte
extern unk_858fdc:byte
extern unk_85904c:byte
public sub_6d14d0
public loc_6d14f2
public loc_6d158d
public loc_6d15c6
public loc_6d1601
.text segment byte public use32 'CODE'
sub_6d14d0:
sub esp, 018h
push esi
mov esi, ecx
test byte ptr [esi + 0429h], 2
push edi
je short loc_6d14f2
mov eax, dword ptr [esp + 024h]
push eax
call near ptr sub_6d13a0
pop edi
pop esi
add esp, 018h
ret 8
loc_6d14f2:
cmp dword ptr [esi + 0590h], 9
mov edi, dword ptr [esp + 024h]
jne near ptr loc_6d158d
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
sub esp, 0Ch
fmul dword ptr ds:[unk_858ef4]
mov ecx, esp
sub esp, 0Ch
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr [eax + 014h]
mov dword ptr [ecx], edx
fmul dword ptr ds:[unk_858ef4]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_858ef4]
fstp dword ptr [esp + 028h]
fld dword ptr [edi + 08Ch]
mov edx, dword ptr [esp + 028h]
fmul dword ptr ds:[unk_85904c]
fld st(0)
fmul dword ptr [eax + 020h]
fstp dword ptr [esp + 02Ch]
fld st(0)
fmul dword ptr [eax + 024h]
fstp dword ptr [esp + 030h]
fmul dword ptr [eax + 028h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp short loc_6d15c6
loc_6d158d:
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
loc_6d15c6:
mov al, byte ptr [esp + 028h]
cmp al, byte ptr [esi + 0488h]
jae short loc_6d1601
movzx edx, al
mov ecx, dword ptr [esi + edx*4 + 0464h]
test ecx, ecx
lea eax, [esi + edx*4 + 0464h]
jne short loc_6d1601
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
inc byte ptr [esi + 0484h]
mov al, 1
pop edi
pop esi
add esp, 018h
ret 8
loc_6d1601:
pop edi
xor al, al
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
