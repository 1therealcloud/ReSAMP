.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
public _ZN20CPedGeometryAnalyser17ComputeEntityDirsERK7CEntityP7CVector
public loc_5f1529
public loc_5f1545
public loc_5f155f
public loc_5f1579
.text segment byte public use32 'CODE'
_ZN20CPedGeometryAnalyser17ComputeEntityDirsERK7CEntityP7CVector:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
sub esp, 018h
test eax, eax
je short loc_5f1529
push esi
lea edx, [eax + 010h]
mov esi, dword ptr [edx]
mov dword ptr [esp + 4], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 8], esi
mov dword ptr [esp + 0Ch], edx
pop esi
jmp short loc_5f1545
loc_5f1529:
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 8], 0
fsin
fchs
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [ecx + 010h]
fcos
fstp dword ptr [esp + 4]
loc_5f1545:
test eax, eax
je short loc_5f155f
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
jmp short loc_5f1579
loc_5f155f:
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 014h], 0
fcos
fstp dword ptr [esp + 0Ch]
fld dword ptr [ecx + 010h]
fsin
fstp dword ptr [esp + 010h]
loc_5f1579:
mov eax, dword ptr [esp + 020h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[fMinusOne]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
fstp dword ptr [eax + 0Ch]
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
fmul dword ptr ds:[fMinusOne]
mov edx, dword ptr [esp + 010h]
add eax, 024h
fstp dword ptr [eax - 014h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax - 010h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax - 0Ch]
fld dword ptr [esp + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax - 8]
fld dword ptr [esp + 8]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [eax - 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
