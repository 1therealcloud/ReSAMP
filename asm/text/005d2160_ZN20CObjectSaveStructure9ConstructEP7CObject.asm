.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix:near
public _ZN20CObjectSaveStructure9ConstructEP7CObject
public loc_5d21cd
public loc_5d21d9
public loc_5d21e5
public loc_5d21f2
public loc_5d21ff
public loc_5d220c
public loc_5d2219
.text segment byte public use32 'CODE'
_ZN20CObjectSaveStructure9ConstructEP7CObject:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
push eax
mov esi, ecx
call near ptr _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix
mov cl, byte ptr [edi + 013Dh]
mov byte ptr [esi + 018h], cl
mov dx, word ptr [edi + 013Eh]
mov word ptr [esi + 01Ah], dx
mov eax, dword ptr [edi + 0150h]
mov dword ptr [esi + 01Ch], eax
mov ecx, dword ptr [edi + 01Ch]
xor al, al
mov byte ptr [esi + 024h], al
mov dword ptr [esi + 020h], ecx
mov edx, dword ptr [edi + 0140h]
mov dword ptr [esi + 028h], edx
mov cl, byte ptr [edi + 013Ch]
mov byte ptr [esi + 02Ch], cl
mov dl, byte ptr [edi + 0144h]
mov byte ptr [esi + 02Dh], dl
mov cl, byte ptr [edi + 0145h]
mov byte ptr [esi + 02Fh], al
mov byte ptr [esi + 02Eh], cl
mov cl, byte ptr [edi + 040h]
mov al, 4
db 084h,0C8h ; test al, cl
je short loc_5d21cd
mov byte ptr [esi + 02Fh], 1
loc_5d21cd:
mov ecx, dword ptr [edi + 040h]
test ch, 020h
je short loc_5d21d9
or byte ptr [esi + 02Fh], 2
loc_5d21d9:
test dword ptr [edi + 040h], 040000h
je short loc_5d21e5
or byte ptr [esi + 02Fh], al
loc_5d21e5:
test dword ptr [edi + 040h], 080000h
je short loc_5d21f2
or byte ptr [esi + 02Fh], 8
loc_5d21f2:
test dword ptr [edi + 040h], 0100000h
je short loc_5d21ff
or byte ptr [esi + 02Fh], 010h
loc_5d21ff:
test dword ptr [edi + 040h], 0200000h
je short loc_5d220c
or byte ptr [esi + 02Fh], 020h
loc_5d220c:
test dword ptr [edi + 040h], 0800000h
je short loc_5d2219
or byte ptr [esi + 02Fh], 040h
loc_5d2219:
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
