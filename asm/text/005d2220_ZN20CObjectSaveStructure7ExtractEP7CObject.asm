.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix:near
public _ZN20CObjectSaveStructure7ExtractEP7CObject
public loc_5d228a
public loc_5d228d
public loc_5d22a1
public loc_5d22a7
public loc_5d22b9
public loc_5d22be
public loc_5d22d1
public loc_5d22d6
public loc_5d22e9
public loc_5d22ee
public loc_5d2301
public loc_5d2306
public loc_5d231f
.text segment byte public use32 'CODE'
_ZN20CObjectSaveStructure7ExtractEP7CObject:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push edi
push eax
mov edi, ecx
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov cl, byte ptr [edi + 018h]
mov byte ptr [esi + 013Dh], cl
mov dx, word ptr [edi + 01Ah]
mov word ptr [esi + 013Eh], dx
mov eax, dword ptr [edi + 01Ch]
mov dword ptr [esi + 0150h], eax
mov ecx, dword ptr [edi + 020h]
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [edi + 028h]
mov dword ptr [esi + 0140h], edx
mov al, byte ptr [edi + 02Ch]
mov byte ptr [esi + 013Ch], al
mov cl, byte ptr [edi + 02Dh]
mov byte ptr [esi + 0144h], cl
mov dl, byte ptr [edi + 02Eh]
mov byte ptr [esi + 0145h], dl
test byte ptr [edi + 02Fh], 1
mov ecx, dword ptr [esi + 040h]
mov eax, 4
je short loc_5d228a
or ecx, eax
jmp short loc_5d228d
loc_5d228a:
and ecx, 0FFFFFFFBh
loc_5d228d:
mov dword ptr [esi + 040h], ecx
test byte ptr [edi + 02Fh], 2
mov ecx, dword ptr [esi + 040h]
je short loc_5d22a1
or ecx, 02000h
jmp short loc_5d22a7
loc_5d22a1:
and ecx, 0FFFFDFFFh
loc_5d22a7:
mov dword ptr [esi + 040h], ecx
test byte ptr [edi + 02Fh], al
mov eax, dword ptr [esi + 040h]
je short loc_5d22b9
or eax, 040000h
jmp short loc_5d22be
loc_5d22b9:
and eax, 0FFFBFFFFh
loc_5d22be:
mov dword ptr [esi + 040h], eax
test byte ptr [edi + 02Fh], 8
mov eax, dword ptr [esi + 040h]
je short loc_5d22d1
or eax, 080000h
jmp short loc_5d22d6
loc_5d22d1:
and eax, 0FFF7FFFFh
loc_5d22d6:
mov dword ptr [esi + 040h], eax
test byte ptr [edi + 02Fh], 010h
mov eax, dword ptr [esi + 040h]
je short loc_5d22e9
or eax, 0100000h
jmp short loc_5d22ee
loc_5d22e9:
and eax, 0FFEFFFFFh
loc_5d22ee:
mov dword ptr [esi + 040h], eax
test byte ptr [edi + 02Fh], 020h
mov eax, dword ptr [esi + 040h]
je short loc_5d2301
or eax, 0200000h
jmp short loc_5d2306
loc_5d2301:
and eax, 0FFDFFFFFh
loc_5d2306:
mov dword ptr [esi + 040h], eax
test byte ptr [edi + 02Fh], 040h
mov eax, dword ptr [esi + 040h]
je short loc_5d231f
or eax, 0800000h
pop edi
mov dword ptr [esi + 040h], eax
pop esi
ret 4
loc_5d231f:
and eax, 0FF7FFFFFh
pop edi
mov dword ptr [esi + 040h], eax
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
