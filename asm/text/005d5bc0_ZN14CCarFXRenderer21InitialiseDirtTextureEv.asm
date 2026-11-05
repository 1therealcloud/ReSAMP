.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z13RwTextureReadPKcS0_:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _ZN14CCarFXRenderer16ms_aDirtTexturesE:byte
extern _ZN15CClothesBuilder11CopyTextureEP9RwTexture:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aVehicle:byte
extern aVehiclegrunge2:byte
public _ZN14CCarFXRenderer21InitialiseDirtTextureEv
public loc_5d5c14
public loc_5d5c18
public loc_5d5c66
public loc_5d5ca2
public loc_5d5cfd
public loc_5d5d1d
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer21InitialiseDirtTextureEv:
sub esp, 028h
push ebx
push ebp
push esi
push edi
push offset aVehicle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push 0
push offset aVehiclegrunge2
call near ptr _Z13RwTextureReadPKcS0_
mov ecx, eax
mov eax, dword ptr [ecx]
mov byte ptr [ecx + 050h], 2
mov esi, dword ptr [eax + 0Ch]
mov eax, dword ptr [eax + 010h]
mov ebx, 0FF0h
add esp, 010h
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 02Ch], eax
xor ebp, ebp
mov dword ptr [esp + 024h], ebx
jmp short loc_5d5c18
loc_5d5c14:
mov ecx, dword ptr [esp + 028h]
loc_5d5c18:
push ecx
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
push offset aVehiclegrunge2
push eax
mov dword ptr [ebp*4 + _ZN14CCarFXRenderer16ms_aDirtTexturesE], eax
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
mov ecx, dword ptr [ebp*4 + _ZN14CCarFXRenderer16ms_aDirtTexturesE]
mov eax, dword ptr [ecx]
push 3
push 0
push eax
mov dword ptr [esp + 04Ch], eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edi, eax
mov eax, dword ptr [esp + 044h]
add esp, 018h
test eax, eax
mov dword ptr [esp + 018h], edi
jle near ptr loc_5d5d1d
xor ecx, ecx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], eax
loc_5d5c66:
test esi, esi
jle near ptr loc_5d5cfd
mov eax, ebx
cdq
and edx, 0Fh
add eax, edx
mov ebx, eax
mov eax, dword ptr [esp + 018h]
lea esi, [edi + 1]
mov edx, eax
sub edx, esi
sub eax, esi
add edx, 2
sar ebx, 4
add ecx, esi
sub edi, esi
add eax, 3
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 010h], eax
loc_5d5ca2:
movzx eax, byte ptr [edi + ecx*1]
imul eax, ebp
cdq
and edx, 0Fh
add eax, edx
sar eax, 4
add al, bl
mov byte ptr [edi + ecx*1], al
movzx eax, byte ptr [ecx]
mov esi, dword ptr [esp + 030h]
imul eax, ebp
cdq
and edx, 0Fh
add eax, edx
sar eax, 4
add al, bl
mov byte ptr [ecx], al
movzx eax, byte ptr [esi + ecx*1]
imul eax, ebp
cdq
and edx, 0Fh
add eax, edx
sar eax, 4
add al, bl
mov byte ptr [esi + ecx*1], al
mov eax, dword ptr [esp + 010h]
add ecx, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5d5ca2
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 024h]
loc_5d5cfd:
mov ecx, dword ptr [esp + 01Ch]
lea eax, [esi*4]
add ecx, eax
mov eax, dword ptr [esp + 020h]
dec eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], eax
jne near ptr loc_5d5c66
loc_5d5d1d:
mov ecx, dword ptr [esp + 034h]
push ecx
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
sub ebx, 0FFh
inc ebp
test ebx, ebx
mov dword ptr [esp + 024h], ebx
jg near ptr loc_5d5c14
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 028h
ret
db 090h
.text ends
end
