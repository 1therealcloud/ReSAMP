.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern aInt_house:byte
extern aInt_office:byte
extern sub_4d3a60:near
extern sub_4d41c0:near
extern unk_c18c20:byte
extern unk_c18c3c:byte
extern unk_c18c40:byte
extern unk_c18c44:byte
extern unk_c18c48:byte
extern unk_c18c4c:byte
extern unk_c18c50:byte
extern unk_c18c54:byte
extern unk_c18c58:byte
extern unk_c18c5c:byte
extern unk_c18c60:byte
extern unk_c18c64:byte
extern unk_c18c68:byte
extern unk_c18c6c:byte
extern unk_c18c70:byte
extern unk_c18c74:byte
extern unk_c18c78:byte
extern unk_c18c7c:byte
extern unk_c18c80:byte
public _ZN13CCarEnterExit34SetAnimOffsetForEnterOrExitVehicleEv
public loc_64f8fd
public loc_64f96e
public loc_64f977
public loc_64f9c8
public loc_64fa04
public loc_64fa0d
public loc_64fa5f
public loc_64fa9b
public loc_64faa4
public loc_64faf5
public loc_64fb31
public loc_64fb3a
public loc_64fb8c
public loc_64fba5
.text segment byte public use32 'CODE'
_ZN13CCarEnterExit34SetAnimOffsetForEnterOrExitVehicleEv:
mov al, byte ptr ds:[unk_c18c20]
sub esp, 0Ch
test al, al
jne near ptr loc_64fba5
push ebx
push esi
push edi
push offset aInt_house
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push offset aInt_office
mov edi, eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ebx, eax
lea eax, [ebx + 063E7h]
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
lea ecx, [edi + 063E7h]
push 8
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push ebx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
push edi
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
push 070h
push 0
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 4]
push eax
call near ptr sub_4d41c0
add esp, 030h
cmp word ptr [esi + 6], 0
jle short loc_64f8fd
mov dl, byte ptr [esi + 4]
mov esi, dword ptr [esi + 8]
shr dl, 1
add esi, 014h
mov eax, dword ptr [esi]
mov dword ptr ds:[unk_c18c3c], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr ds:[unk_c18c40], ecx
mov edx, dword ptr [esi + 8]
mov dword ptr ds:[unk_c18c44], edx
loc_64f8fd:
mov dword ptr [esp + 0Ch], 0BFEBC001h
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0BEA70001h
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0BC4FFFFDh
mov edx, dword ptr [esp + 014h]
push 0151h
push 054h
mov dword ptr ds:[unk_c18c48], eax
mov dword ptr ds:[unk_c18c4c], ecx
mov dword ptr ds:[unk_c18c50], edx
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 4]
push eax
call near ptr sub_4d41c0
mov ax, word ptr [esi + 6]
add esp, 0Ch
test ax, ax
jle short loc_64f9c8
mov cl, byte ptr [esi + 4]
movsx eax, ax
shr cl, 1
dec eax
test cl, 1
je short loc_64f96e
mov ecx, dword ptr [esi + 8]
shl eax, 5
add eax, ecx
jmp short loc_64f977
loc_64f96e:
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
lea eax, [eax + edx*4]
loc_64f977:
add eax, 014h
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_c18c54], ecx
fld dword ptr ds:[unk_c18c54]
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c18c58], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_c18c5c], eax
mov cl, byte ptr [esi + 4]
mov esi, dword ptr [esi + 8]
fsub dword ptr [esi + 014h]
shr cl, 1
fstp dword ptr ds:[unk_c18c54]
fld dword ptr ds:[unk_c18c58]
fsub dword ptr [esi + 018h]
fstp dword ptr ds:[unk_c18c58]
fld dword ptr ds:[unk_c18c5c]
fsub dword ptr [esi + 01Ch]
fstp dword ptr ds:[unk_c18c5c]
loc_64f9c8:
push 0154h
push 054h
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 4]
push eax
call near ptr sub_4d41c0
mov ax, word ptr [esi + 6]
add esp, 0Ch
test ax, ax
jle short loc_64fa5f
mov dl, byte ptr [esi + 4]
movsx eax, ax
shr dl, 1
dec eax
test dl, 1
je short loc_64fa04
mov ecx, dword ptr [esi + 8]
shl eax, 5
add eax, ecx
jmp short loc_64fa0d
loc_64fa04:
mov ecx, dword ptr [esi + 8]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
loc_64fa0d:
add eax, 014h
mov edx, dword ptr [eax]
mov dword ptr ds:[unk_c18c60], edx
fld dword ptr ds:[unk_c18c60]
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c18c64], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr ds:[unk_c18c68], edx
mov al, byte ptr [esi + 4]
mov esi, dword ptr [esi + 8]
fsub dword ptr [esi + 014h]
shr al, 1
fstp dword ptr ds:[unk_c18c60]
fld dword ptr ds:[unk_c18c64]
fsub dword ptr [esi + 018h]
fstp dword ptr ds:[unk_c18c64]
fld dword ptr ds:[unk_c18c68]
fsub dword ptr [esi + 01Ch]
fstp dword ptr ds:[unk_c18c68]
loc_64fa5f:
push 0148h
push 055h
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 4]
push eax
call near ptr sub_4d41c0
mov ax, word ptr [esi + 6]
add esp, 0Ch
test ax, ax
jle short loc_64faf5
mov cl, byte ptr [esi + 4]
movsx eax, ax
shr cl, 1
dec eax
test cl, 1
je short loc_64fa9b
mov ecx, dword ptr [esi + 8]
shl eax, 5
add eax, ecx
jmp short loc_64faa4
loc_64fa9b:
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
lea eax, [eax + edx*4]
loc_64faa4:
add eax, 014h
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_c18c6c], ecx
fld dword ptr ds:[unk_c18c6c]
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c18c70], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_c18c74], eax
mov cl, byte ptr [esi + 4]
mov esi, dword ptr [esi + 8]
fsub dword ptr [esi + 014h]
shr cl, 1
fstp dword ptr ds:[unk_c18c6c]
fld dword ptr ds:[unk_c18c70]
fsub dword ptr [esi + 018h]
fstp dword ptr ds:[unk_c18c70]
fld dword ptr ds:[unk_c18c74]
fsub dword ptr [esi + 01Ch]
fstp dword ptr ds:[unk_c18c74]
loc_64faf5:
push 0157h
push 054h
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 4]
push eax
call near ptr sub_4d41c0
mov ax, word ptr [esi + 6]
add esp, 0Ch
test ax, ax
jle short loc_64fb8c
mov dl, byte ptr [esi + 4]
movsx eax, ax
shr dl, 1
dec eax
test dl, 1
je short loc_64fb31
mov ecx, dword ptr [esi + 8]
shl eax, 5
add eax, ecx
jmp short loc_64fb3a
loc_64fb31:
mov ecx, dword ptr [esi + 8]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
loc_64fb3a:
add eax, 014h
mov edx, dword ptr [eax]
mov dword ptr ds:[unk_c18c78], edx
fld dword ptr ds:[unk_c18c78]
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c18c7c], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr ds:[unk_c18c80], edx
mov al, byte ptr [esi + 4]
mov esi, dword ptr [esi + 8]
fsub dword ptr [esi + 014h]
shr al, 1
fstp dword ptr ds:[unk_c18c78]
fld dword ptr ds:[unk_c18c7c]
fsub dword ptr [esi + 018h]
fstp dword ptr ds:[unk_c18c7c]
fld dword ptr ds:[unk_c18c80]
fsub dword ptr [esi + 01Ch]
fstp dword ptr ds:[unk_c18c80]
loc_64fb8c:
push edi
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
push ebx
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
pop edi
pop esi
mov byte ptr ds:[unk_c18c20], 1
pop ebx
loc_64fba5:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
