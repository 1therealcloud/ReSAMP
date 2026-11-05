.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858b3c:byte
extern unk_858c48:byte
extern unk_859014:byte
extern unk_96f854:byte
public _ZN6CWorld16RemoveFallenCarsEv
public loc_565ea0
public loc_565ecc
public loc_565ecf
public loc_565ef5
public loc_565f18
public loc_565f2a
public loc_565f45
public loc_565f52
public loc_565f5e
public loc_565f61
public loc_565fb0
public loc_565fe8
public loc_565fed
public loc_56606c
public loc_56609b
public loc_5660a3
.text segment byte public use32 'CODE'
_ZN6CWorld16RemoveFallenCarsEv:
sub esp, 02Ch
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_5660a3
mov ebp, edi
imul ebp, ebp, 0A18h
loc_565ea0:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 0A18h
test cl, cl
js near ptr loc_56609b
mov esi, dword ptr [ebx]
add esi, ebp
je near ptr loc_56609b
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_565ecc
add eax, 030h
jmp short loc_565ecf
loc_565ecc:
lea eax, [esi + 4]
loc_565ecf:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 5
jp near ptr loc_56609b
cmp byte ptr [esi + 04A4h], 2
jne short loc_565ef5
test dword ptr [esi + 040h], 020000000h
je short loc_565f52
loc_565ef5:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_565f52
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_565f18
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_565f52
loc_565f18:
mov al, byte ptr [esi + 04A4h]
cmp al, 1
je short loc_565f2a
cmp al, 3
jne near ptr loc_56609b
loc_565f2a:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_565f45
cmp al, 5
jae short loc_565f45
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_565f45:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
jmp near ptr loc_56609b
loc_565f52:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_565f5e
add eax, 030h
jmp short loc_565f61
loc_565f5e:
lea eax, [esi + 4]
loc_565f61:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 0
push 0497423FEh
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 038h]
push ecx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [esp + 010h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_565fed
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_565fe8
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_565fb0:
fld dword ptr [ecx + 4]
mov edx, dword ptr [eax]
mov eax, dword ptr [esi]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [esp + 028h], edx
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call dword ptr [eax + 038h]
jmp near ptr loc_56606c
loc_565fe8:
add eax, 030h
jmp short loc_565fb0
loc_565fed:
movzx ecx, word ptr [esp + 012h]
imul ecx, ecx, 01Ch
movzx eax, ax
mov edx, dword ptr [eax*4 + unk_96f854]
lea eax, [edx + ecx*1]
movsx ecx, word ptr [eax + 0Ch]
movsx edx, word ptr [eax + 0Ah]
movsx eax, word ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
push 1
sub esp, 0Ch
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esi]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
mov eax, esp
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
fadd dword ptr ds:[unk_858b3c]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call dword ptr [edx + 038h]
loc_56606c:
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
add esi, 044h
mov dword ptr [esp + 034h], 0
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi], edx
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
loc_56609b:
test edi, edi
jne near ptr loc_565ea0
loc_5660a3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
