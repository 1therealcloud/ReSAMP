.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind32SwitchRoadsOffInAreaForOneRegionEffffffbbib:near
public _ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb
public loc_452c93
public loc_452d18
public loc_452d93
public loc_452db2
public loc_452df1
public loc_452e2d
public loc_452eea
.text segment byte public use32 'CODE'
_ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb:
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 030h]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
mov ebp, ecx
xor esi, esi
loc_452c93:
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 03Ch]
push esi
push ecx
mov ecx, dword ptr [esp + 040h]
push edx
mov edx, dword ptr [esp + 040h]
push edi
push ebx
push eax
mov eax, dword ptr [esp + 048h]
push ecx
push edx
push eax
mov ecx, ebp
call near ptr _ZN9CPathFind32SwitchRoadsOffInAreaForOneRegionEffffffbbib
inc esi
cmp esi, 040h
jl short loc_452c93
mov eax, dword ptr [ebp + 03568h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 01Ch], ecx
jle near ptr loc_452e2d
lea eax, [ebp + 03580h]
mov dword ptr [esp + 018h], eax
lea eax, [ebp + 03578h]
mov dword ptr [esp + 014h], eax
lea eax, [ebp + 03570h]
lea esi, [ebp + 0357Ch]
lea edi, [ebp + 03574h]
lea edx, [ebp + 0356Ch]
lea ebx, [ebp + 03588h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 024h], edi
loc_452d18:
fld dword ptr [edx]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 1
jne near ptr loc_452df1
fld dword ptr [edi]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne near ptr loc_452df1
fld dword ptr [esi]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 1
jne near ptr loc_452df1
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jp near ptr loc_452df1
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jp near ptr loc_452df1
mov eax, dword ptr [esp + 018h]
fld dword ptr [eax]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jp short loc_452df1
mov edi, dword ptr [ebp + 03568h]
dec edi
cmp ecx, edi
mov eax, ecx
jge short loc_452db2
loc_452d93:
mov ecx, 7
mov esi, ebx
mov edi, edx
rep movsd
mov ecx, dword ptr [ebp + 03568h]
inc eax
dec ecx
cmp eax, ecx
jl short loc_452d93
mov esi, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
loc_452db2:
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [ebp + 03568h]
sub eax, 01Ch
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 014h]
dec edi
sub eax, 01Ch
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebp + 03568h], edi
mov edi, dword ptr [esp + 024h]
sub eax, 01Ch
dec ecx
sub esi, 01Ch
sub edi, 01Ch
sub ebx, 01Ch
mov dword ptr [esp + 018h], eax
sub edx, 01Ch
loc_452df1:
add dword ptr [esp + 010h], 01Ch
add dword ptr [esp + 014h], 01Ch
mov eax, dword ptr [esp + 018h]
add eax, 01Ch
inc ecx
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ebp + 03568h]
add esi, 01Ch
add edi, 01Ch
add ebx, 01Ch
add edx, 01Ch
cmp ecx, eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 024h], edi
jl near ptr loc_452d18
loc_452e2d:
mov al, byte ptr [esp + 04Ch]
test al, al
jne near ptr loc_452eea
mov eax, dword ptr [ebp + 03568h]
cmp eax, 040h
jge near ptr loc_452eea
fld dword ptr [esp + 02Ch]
imul eax, eax, 01Ch
fstp dword ptr [eax + ebp*1 + 0356Ch]
mov edx, dword ptr [ebp + 03568h]
fld dword ptr [esp + 030h]
imul edx, edx, 01Ch
fstp dword ptr [edx + ebp*1 + 03570h]
mov eax, dword ptr [ebp + 03568h]
fld dword ptr [esp + 034h]
imul eax, eax, 01Ch
fstp dword ptr [eax + ebp*1 + 03574h]
mov ecx, dword ptr [ebp + 03568h]
fld dword ptr [esp + 038h]
imul ecx, ecx, 01Ch
fstp dword ptr [ecx + ebp*1 + 03578h]
mov edx, dword ptr [ebp + 03568h]
fld dword ptr [esp + 03Ch]
add edx, 01E9h
imul edx, edx, 01Ch
fstp dword ptr [edx + ebp*1]
mov eax, dword ptr [ebp + 03568h]
fld dword ptr [esp + 040h]
mov dl, byte ptr [esp + 044h]
imul eax, eax, 01Ch
fstp dword ptr [eax + ebp*1 + 03580h]
mov ecx, dword ptr [ebp + 03568h]
imul ecx, ecx, 01Ch
mov byte ptr [ecx + ebp*1 + 03584h], dl
mov eax, dword ptr [ebp + 03568h]
mov cl, byte ptr [esp + 048h]
imul eax, eax, 01Ch
mov byte ptr [eax + ebp*1 + 03585h], cl
inc dword ptr [ebp + 03568h]
loc_452eea:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 024h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
