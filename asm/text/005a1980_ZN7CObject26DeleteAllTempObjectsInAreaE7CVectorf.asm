.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN7CObject26DeleteAllTempObjectsInAreaE7CVectorf
public loc_5a19b0
public loc_5a19ea
public loc_5a19fb
public loc_5a1a0c
public loc_5a1a61
public loc_5a1a65
public loc_5a1a8c
public loc_5a1a90
public loc_5a1a98
public loc_5a1aa0
.text segment byte public use32 'CODE'
_ZN7CObject26DeleteAllTempObjectsInAreaE7CVectorf:
sub esp, 010h
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [eax + 8]
xor ecx, ecx
cmp edx, ecx
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 8], ecx
jle near ptr loc_5a1a8c
push ebx
push ebp
push esi
mov dword ptr [esp + 0Ch], ecx
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5a19b0:
mov edx, dword ptr [eax + 4]
cmp byte ptr [ecx + edx*1], 0
js near ptr loc_5a1a65
mov esi, dword ptr [eax]
add esi, dword ptr [esp + 010h]
je near ptr loc_5a1a65
cmp byte ptr [esi + 013Ch], 3
jne near ptr loc_5a1a65
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne near ptr loc_5a1a90
lea ebx, [esi + 4]
lea ebp, [esi + 4]
loc_5a19ea:
test eax, eax
lea edi, [eax + 030h]
jne near ptr loc_5a1a98
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_5a19fb:
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_5a1aa0
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_5a1a0c:
fld dword ptr [esp + 02Ch]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 02Ch]
fsub dword ptr [ecx + 8]
fmulp st(1), st(0)
fld dword ptr [esp + 028h]
fsub dword ptr [edx + 4]
fld dword ptr [esp + 028h]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fsub dword ptr [ebx]
fld dword ptr [esp + 024h]
fsub dword ptr [ebp]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fcompp
fnstsw ax
test ah, 041h
jne short loc_5a1a61
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
loc_5a1a61:
mov eax, dword ptr [esp + 014h]
loc_5a1a65:
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
inc ecx
add esi, 019Ch
cmp ecx, edx
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 010h], esi
jl near ptr loc_5a19b0
pop edi
pop esi
pop ebp
pop ebx
loc_5a1a8c:
add esp, 010h
ret
loc_5a1a90:
lea ebp, [eax + 030h]
jmp near ptr loc_5a19ea
loc_5a1a98:
lea edx, [eax + 030h]
jmp near ptr loc_5a19fb
loc_5a1aa0:
add eax, 030h
jmp near ptr loc_5a1a0c
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
