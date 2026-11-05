.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore13IncludeEntityEiP7CEntity
public loc_404ca6
public loc_404cad
public loc_404ce6
public loc_404cf4
public loc_404d22
public loc_404d2e
.text segment byte public use32 'CODE'
_ZN9CIplStore13IncludeEntityEiP7CEntity:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 4]
cmp byte ptr [edx + ecx*1], 0
jns short loc_404ca6
xor ecx, ecx
jmp short loc_404cad
loc_404ca6:
mov edx, dword ptr [eax]
imul ecx, ecx, 034h
add ecx, edx
loc_404cad:
mov eax, dword ptr [esp + 8]
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 1
push esi
jne short loc_404cf4
mov edx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
sub eax, dword ptr [edx]
mov esi, eax
mov eax, 092492493h
imul esi
add edx, esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movsx eax, word ptr [ecx + 022h]
cmp edx, eax
jge short loc_404ce6
mov word ptr [ecx + 022h], dx
loc_404ce6:
movsx eax, word ptr [ecx + 024h]
cmp edx, eax
jle short loc_404d2e
mov word ptr [ecx + 024h], dx
pop esi
ret
loc_404cf4:
cmp dl, 5
jne short loc_404d2e
mov edx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
sub eax, dword ptr [edx]
mov esi, eax
mov eax, 092492493h
imul esi
add edx, esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movsx eax, word ptr [ecx + 026h]
cmp edx, eax
jge short loc_404d22
mov word ptr [ecx + 026h], dx
loc_404d22:
movsx eax, word ptr [ecx + 028h]
cmp edx, eax
jle short loc_404d2e
mov word ptr [ecx + 028h], dx
loc_404d2e:
pop esi
ret
.text ends
end
