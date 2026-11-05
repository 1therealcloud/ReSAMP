.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CReplay6RecordE:byte
extern __ftol2:near
extern sub_45b170:near
extern unk_858628:byte
extern unk_859c34:byte
extern unk_97fb74:byte
extern unk_b6ec20:byte
public sub_45c940
public loc_45c9f1
public loc_45ca37
public loc_45ca3b
.text segment byte public use32 'CODE'
sub_45c940:
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
mov dl, byte ptr [esp + 8]
push esi
lea esi, [eax + ecx*1]
push edi
mov edi, dword ptr [esp + 0Ch]
mov byte ptr [esi + 1], dl
mov byte ptr [esi], 4
fld dword ptr [edi + 0558h]
fmul dword ptr ds:[unk_859c34]
call near ptr __ftol2
mov byte ptr [esi + 2], al
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [esi + 018h]
call near ptr _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix
mov cx, word ptr [edi + 04D4h]
mov word ptr [esi + 02Eh], cx
fld dword ptr [edi + 012Ch]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [esi + 030h], al
mov edx, dword ptr [edi + 01Ch]
mov al, byte ptr [esi + 031h]
shr edx, 7
xor dl, al
and dl, 1
xor al, dl
mov byte ptr [esi + 031h], al
mov cl, al
mov eax, dword ptr [edi + 01Ch]
shr eax, 01Eh
shl al, 1
xor al, cl
and al, 2
xor al, cl
mov byte ptr [esi + 031h], al
mov ecx, dword ptr [edi + 01Ch]
shr ecx, 01Fh
shl cl, 2
xor cl, al
and cl, 4
xor cl, al
push -1
mov byte ptr [esi + 031h], cl
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_45c9f1
mov al, byte ptr ds:[unk_b6ec20]
test al, al
je short loc_45c9f1
and byte ptr [esi + 031h], 0FEh
loc_45c9f1:
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_45ca37
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_45ca37
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
sub eax, dword ptr [ecx]
mov ecx, dword ptr [ecx + 4]
mov edx, eax
mov eax, 06572EC3h
imul edx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
sar eax, 8
inc al
mov byte ptr [esi + 3], al
jmp short loc_45ca3b
loc_45ca37:
mov byte ptr [esi + 3], 0
loc_45ca3b:
mov cx, word ptr [edi + 0740h]
mov word ptr [esi + 02Ch], cx
add esi, 4
push esi
push edi
call near ptr sub_45b170
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add esp, 8
add eax, 034h
pop edi
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
