.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5e9600:near
public _ZNK13CPedAttractor17ComputeAttractPosEiR7CVector
public loc_5ea1b7
public loc_5ea1b8
.text segment byte public use32 'CODE'
_ZNK13CPedAttractor17ComputeAttractPosEiR7CVector:
sub esp, 01Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_5ea1b8
fild dword ptr [esp + 024h]
mov eax, dword ptr [esi + 040h]
mov dword ptr [esp + 4], eax
push edi
fld st(0)
mov edi, dword ptr [esp + 02Ch]
fmul dword ptr [esi + 068h]
mov ecx, edi
fld st(1)
fmul dword ptr [esi + 06Ch]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esi + 070h]
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 05Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [esi + 060h]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fld dword ptr [esi + 064h]
mov dword ptr [ecx], edx
fsub dword ptr [esp + 020h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 028h]
test eax, eax
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
je short loc_5ea1b7
mov ecx, esi
call near ptr sub_5e9600
fadd dword ptr [edi]
mov ecx, esi
fstp dword ptr [edi]
call near ptr sub_5e9600
fadd dword ptr [edi + 4]
fstp dword ptr [edi + 4]
loc_5ea1b7:
pop edi
loc_5ea1b8:
pop esi
add esp, 01Ch
ret 8
db 090h
.text ends
end
