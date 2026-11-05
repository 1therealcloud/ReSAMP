.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aImageWidthOrHe:byte
extern aInvalidBitDept:byte
extern aInvalidColorTy:byte
extern aInvalidColor_0:byte
extern aInvalidImageSi:byte
extern aUnknownCompres:byte
extern aUnknownFilterM:byte
extern aUnknownInterla:byte
extern aWidthTooLargeT:byte
extern sub_7d34f0:near
extern sub_7d3510:near
public sub_7d1d60
public loc_7d1d8c
public loc_7d1d9a
public loc_7d1daa
public loc_7d1db8
public loc_7d1de7
public loc_7d1dfe
public loc_7d1e14
public loc_7d1e20
public loc_7d1e2f
public loc_7d1e34
public loc_7d1e4a
public loc_7d1e67
public loc_7d1e85
public loc_7d1ea3
public loc_7d1ed4
public loc_7d1ed8
public loc_7d1ee0
public loc_7d1f20
public loc_7d1f2c
.text segment byte public use32 'CODE'
sub_7d1d60:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
test ebx, ebx
je near ptr loc_7d1f2c
mov esi, dword ptr [esp + 014h]
test esi, esi
je near ptr loc_7d1f2c
mov edi, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 020h]
test edi, edi
je short loc_7d1d8c
test ebp, ebp
jne short loc_7d1d9a
loc_7d1d8c:
push offset aImageWidthOrHe
push ebx
call near ptr sub_7d34f0
add esp, 8
loc_7d1d9a:
cmp edi, 07FFFFFFFh
ja short loc_7d1daa
cmp ebp, 07FFFFFFFh
jbe short loc_7d1db8
loc_7d1daa:
push offset aInvalidImageSi
push ebx
call near ptr sub_7d34f0
add esp, 8
loc_7d1db8:
mov ecx, dword ptr [esp + 024h]
cmp ecx, 1
je short loc_7d1de7
cmp ecx, 2
je short loc_7d1de7
cmp ecx, 4
je short loc_7d1de7
cmp ecx, 8
je short loc_7d1de7
cmp ecx, 010h
je short loc_7d1de7
push offset aInvalidBitDept
push ebx
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
loc_7d1de7:
mov ebx, dword ptr [esp + 028h]
test ebx, ebx
jl short loc_7d1dfe
cmp ebx, 1
je short loc_7d1dfe
cmp ebx, 5
je short loc_7d1dfe
cmp ebx, 6
jle short loc_7d1e14
loc_7d1dfe:
mov eax, dword ptr [esp + 014h]
push offset aInvalidColorTy
push eax
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
loc_7d1e14:
cmp ebx, 3
jne short loc_7d1e20
cmp ecx, 8
jg short loc_7d1e34
jmp short loc_7d1e4a
loc_7d1e20:
cmp ebx, 2
je short loc_7d1e2f
cmp ebx, 4
je short loc_7d1e2f
cmp ebx, 6
jne short loc_7d1e4a
loc_7d1e2f:
cmp ecx, 8
jge short loc_7d1e4a
loc_7d1e34:
mov ecx, dword ptr [esp + 014h]
push offset aInvalidColor_0
push ecx
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
loc_7d1e4a:
cmp dword ptr [esp + 02Ch], 2
jl short loc_7d1e67
mov edx, dword ptr [esp + 014h]
push offset aUnknownInterla
push edx
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
loc_7d1e67:
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_7d1e85
mov eax, dword ptr [esp + 014h]
push offset aUnknownCompres
push eax
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
loc_7d1e85:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_7d1ea3
mov ecx, dword ptr [esp + 014h]
push offset aUnknownFilterM
push ecx
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
loc_7d1ea3:
mov dl, byte ptr [esp + 030h]
mov al, byte ptr [esp + 034h]
mov byte ptr [esi + 01Ah], dl
mov dl, byte ptr [esp + 02Ch]
mov dword ptr [esi + 4], ebp
cmp bl, 3
mov dword ptr [esi], edi
mov byte ptr [esi + 018h], cl
mov byte ptr [esi + 019h], bl
mov byte ptr [esi + 01Bh], al
mov byte ptr [esi + 01Ch], dl
pop ebp
je short loc_7d1ed4
test bl, 2
je short loc_7d1ed4
mov byte ptr [esi + 01Dh], 3
jmp short loc_7d1ed8
loc_7d1ed4:
mov byte ptr [esi + 01Dh], 1
loc_7d1ed8:
test bl, 4
je short loc_7d1ee0
inc byte ptr [esi + 01Dh]
loc_7d1ee0:
mov al, byte ptr [esi + 01Dh]
xor edx, edx
imul cl
mov ecx, eax
mov byte ptr [esi + 01Eh], al
and ecx, 0FFh
mov eax, 07FFFFFFFh
lea ebx, [ecx + 7]
sar ebx, 3
div ebx
cmp edi, eax
jbe short loc_7d1f20
mov eax, dword ptr [esp + 010h]
push offset aWidthTooLargeT
push eax
call near ptr sub_7d3510
add esp, 8
mov dword ptr [esi + 0Ch], 0
pop edi
pop esi
pop ebx
ret
loc_7d1f20:
imul ecx, edi
add ecx, 7
shr ecx, 3
mov dword ptr [esi + 0Ch], ecx
loc_7d1f2c:
pop edi
pop esi
pop ebx
ret
.text ends
end
