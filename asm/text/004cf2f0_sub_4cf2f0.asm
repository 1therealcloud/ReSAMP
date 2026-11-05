.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4cf2f0
public loc_4cf312
public loc_4cf335
public loc_4cf33e
public loc_4cf350
public loc_4cf352
public loc_4cf370
public loc_4cf383
public loc_4cf391
public loc_4cf3af
public loc_4cf3d3
public loc_4cf3d7
.text segment byte public use32 'CODE'
sub_4cf2f0:
sub esp, 010h
xor eax, eax
cmp word ptr [ecx + 8], ax
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [ecx + 010h], eax
mov dword ptr [esp + 8], eax
jle near ptr loc_4cf3d3
push ebx
push ebp
push esi
mov dword ptr [esp + 0Ch], eax
push edi
loc_4cf312:
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [ecx + 4]
mov dl, byte ptr [edi + eax*1 + 4]
add edi, eax
movsx eax, word ptr [edi + 6]
shr dl, 1
dec eax
test dl, 1
je short loc_4cf335
mov edx, dword ptr [edi + 8]
shl eax, 5
add eax, edx
jmp short loc_4cf33e
loc_4cf335:
mov edx, dword ptr [edi + 8]
lea eax, [eax + eax*4]
lea eax, [edx + eax*4]
loc_4cf33e:
fld dword ptr [eax + 010h]
fcom dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jne short loc_4cf350
fstp dword ptr [ecx + 010h]
jmp short loc_4cf352
loc_4cf350:
fstp st(0)
loc_4cf352:
movsx eax, word ptr [edi + 6]
dec eax
cmp eax, 1
jl short loc_4cf3af
lea esi, [eax + eax*4]
mov edx, eax
shl esi, 2
shl edx, 5
mov dword ptr [esp + 014h], eax
jmp short loc_4cf370
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4cf370:
mov bl, byte ptr [edi + 4]
mov eax, dword ptr [edi + 8]
shr bl, 1
and bl, 1
lea ecx, [edx + eax*1]
jne short loc_4cf383
lea ecx, [esi + eax*1]
loc_4cf383:
test bl, bl
lea ebp, [edx + eax*1 - 020h]
jne short loc_4cf3d7
lea ebp, [esi + eax*1 - 014h]
add eax, esi
loc_4cf391:
fld dword ptr [ecx + 010h]
sub edx, 020h
fsub dword ptr [ebp + 010h]
sub esi, 014h
fstp dword ptr [eax + 010h]
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_4cf370
mov ecx, dword ptr [esp + 01Ch]
loc_4cf3af:
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 010h]
movsx edx, word ptr [ecx + 8]
inc eax
add edi, 0Ch
cmp eax, edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], edi
jl near ptr loc_4cf312
pop edi
pop esi
pop ebp
pop ebx
loc_4cf3d3:
add esp, 010h
ret
loc_4cf3d7:
add eax, edx
jmp short loc_4cf391
db 090h,090h,090h,090h,090h
.text ends
end
