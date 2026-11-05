.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9ConvR8G8B8A8ToA1R5G5B5:near
extern _D3D9ConvR8G8B8A8ToA4R4G4B4:near
extern _D3D9ConvR8G8B8A8ToA8B8G8R8:near
extern _D3D9ConvR8G8B8A8ToA8L8:near
extern _D3D9ConvR8G8B8A8ToA8R3G3B2:near
extern _D3D9ConvR8G8B8A8ToA8R8G8B8:near
extern _D3D9ConvR8G8B8A8ToL16:near
extern _D3D9ConvR8G8B8A8ToL6V5U5:near
extern _D3D9ConvR8G8B8A8ToL8:near
extern _D3D9ConvR8G8B8A8ToR4G4B4:near
extern _D3D9ConvR8G8B8A8ToR5G5B5:near
extern _D3D9ConvR8G8B8A8ToR5G6B5:near
extern _D3D9ConvR8G8B8A8ToV8U8:near
extern _D3D9ConvR8G8B8A8ToX8B8G8R8:near
extern _D3D9ConvR8G8B8A8ToX8R8G8B8:near
extern __RwD3D9RasterExtOffset:byte
extern __rwD3D9PixelFormatInfo:byte
public _D3D9Raster24_32LinearSetFromImage
public loc_8013ee
public loc_80140a
public loc_801440
public loc_801448
public loc_801450
public loc_80145b
public loc_801473
public loc_80148f
public loc_8014c2
public loc_8014cf
public loc_8014f3
public loc_801500
public loc_80150d
public loc_801517
public loc_801521
public loc_80152b
public loc_801535
public loc_80153f
public loc_801549
public loc_801553
public loc_80155d
public loc_801567
public loc_801571
public loc_80157b
public loc_801585
public loc_80158d
public loc_8015aa
public loc_8015d1
public loc_8015ea
public loc_8015ff
public loc_801639
public loc_80166e
public loc_80169f
public loc_8016d0
public loc_8016ec
public loc_8016f3
public loc_8016fa
public loc_801701
public loc_801708
public loc_80170f
public loc_801716
public loc_80171d
public loc_801724
public loc_80172b
public loc_801732
public loc_801739
public loc_801740
public loc_801747
public loc_80174e
public loc_801753
public loc_80176b
public loc_80179e
public loc_8017b1
public loc_8017cd
public loc_8017e4
public loc_8017ec
public loc_8017f7
public loc_801820
public loc_801860
public loc_8018c4
public loc_801904
.text segment byte public use32 'CODE'
_D3D9Raster24_32LinearSetFromImage:
sub esp, 0410h
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push ebx
mov ebx, dword ptr [esp + 041Ch]
push ebp
push esi
mov esi, dword ptr [esp + 0420h]
mov ecx, dword ptr [ebx + 0Ch]
add eax, esi
cmp ecx, 4
push edi
mov dword ptr [esp + 01Ch], eax
db 0Fh,084h,040h,02h,00h,00h ; je 0x8015ff
cmp ecx, 8
db 0Fh,084h,037h,02h,00h,00h ; je 0x8015ff
cmp ecx, 020h
db 0Fh,085h,026h,04h,00h,00h ; jne 0x8017f7
mov cl, byte ptr [esi + 023h]
and ecx, 0Fh
shl ecx, 8
cmp ecx, 0600h
jne short loc_80145b
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
jle short loc_801448
mov edx, dword ptr [esi + 0Ch]
loc_8013ee:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
imul eax, ebp
add eax, ecx
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov edi, dword ptr [esi + 4]
add ecx, edi
xor edi, edi
test edx, edx
jle short loc_801440
loc_80140a:
xor edx, edx
xor ebx, ebx
mov dl, byte ptr [eax]
mov bl, byte ptr [eax + 1]
or edx, 0FFFFFF00h
add eax, 4
shl edx, 8
or edx, ebx
xor ebx, ebx
mov bl, byte ptr [eax - 2]
add ecx, 4
shl edx, 8
or edx, ebx
inc edi
mov dword ptr [ecx - 4], edx
mov edx, dword ptr [esi + 0Ch]
cmp edi, edx
jl short loc_80140a
mov ebx, dword ptr [esp + 0428h]
loc_801440:
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
jl short loc_8013ee
loc_801448:
mov edx, dword ptr [esp + 01Ch]
mov byte ptr [edx + 8], 0
loc_801450:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410h
ret
loc_80145b:
cmp ecx, 0500h
jne short loc_8014cf
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
db 0Fh,08Eh,087h,03h,00h,00h ; jle 0x8017f7
mov ecx, dword ptr [esi + 0Ch]
loc_801473:
mov eax, dword ptr [ebx + 010h]
mov edi, dword ptr [ebx + 014h]
imul eax, edx
add eax, edi
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov ebp, dword ptr [esi + 4]
add edi, ebp
xor ebp, ebp
test ecx, ecx
jle short loc_8014c2
loc_80148f:
xor ecx, ecx
xor ebx, ebx
mov ch, byte ptr [eax + 3]
mov bl, byte ptr [eax + 1]
mov cl, byte ptr [eax]
add eax, 4
shl ecx, 8
or ecx, ebx
xor ebx, ebx
mov bl, byte ptr [eax - 2]
add edi, 4
shl ecx, 8
or ecx, ebx
inc ebp
mov dword ptr [edi - 4], ecx
mov ecx, dword ptr [esi + 0Ch]
cmp ebp, ecx
jl short loc_80148f
mov ebx, dword ptr [esp + 0428h]
loc_8014c2:
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_801473
db 0E9h,028h,03h,00h,00h ; jmp 0x8017f7
loc_8014cf:
mov ecx, dword ptr [eax + 018h]
xor edi, edi
mov dword ptr [esp + 014h], edi
lea eax, [ecx - 015h]
cmp eax, 060h
db 0Fh,087h,0A9h,00h,00h,00h ; ja 0x80158d
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x801860]
dd offset loc_801860
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x801820]
dd offset loc_801820
loc_8014f3:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToR5G5B5
jmp near ptr loc_80158d
loc_801500:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToR5G6B5
jmp near ptr loc_80158d
loc_80150d:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToA1R5G5B5
jmp short loc_80158d
loc_801517:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToA4R4G4B4
jmp short loc_80158d
loc_801521:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToA8R3G3B2
jmp short loc_80158d
loc_80152b:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToL8
jmp short loc_80158d
loc_801535:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToX8R8G8B8
jmp short loc_80158d
loc_80153f:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToA8R8G8B8
jmp short loc_80158d
loc_801549:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToR4G4B4
jmp short loc_80158d
loc_801553:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToA8L8
jmp short loc_80158d
loc_80155d:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToL16
jmp short loc_80158d
loc_801567:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToV8U8
jmp short loc_80158d
loc_801571:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToL6V5U5
jmp short loc_80158d
loc_80157b:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToA8B8G8R8
jmp short loc_80158d
loc_801585:
mov dword ptr [esp + 014h], offset _D3D9ConvR8G8B8A8ToX8B8G8R8
loc_80158d:
mov al, byte ptr [ecx*4 + __rwD3D9PixelFormatInfo]
mov dword ptr [esp + 018h], edi
mov byte ptr [esp + 013h], al
mov eax, dword ptr [esi + 010h]
cmp eax, edi
db 0Fh,08Eh,045h,02h,00h,00h ; jle 0x8017ec
mov eax, dword ptr [esi + 0Ch]
loc_8015aa:
mov edx, dword ptr [esp + 0428h]
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esi + 018h]
mov edi, dword ptr [edx + 010h]
mov ebx, dword ptr [edx + 014h]
imul edi, ecx
imul ebp, ecx
mov edx, dword ptr [esi + 4]
add edi, ebx
add ebp, edx
xor ebx, ebx
test eax, eax
jle short loc_8015ea
loc_8015d1:
push edi
call dword ptr [esp + 018h]
mov dword ptr [ebp], eax
mov eax, dword ptr [esi + 0Ch]
add esp, 4
add edi, 4
add ebp, 4
inc ebx
cmp ebx, eax
jl short loc_8015d1
loc_8015ea:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esi + 010h]
inc ecx
cmp ecx, edx
mov dword ptr [esp + 018h], ecx
jl short loc_8015aa
db 0E9h,0EDh,01h,00h,00h ; jmp 0x8017ec
loc_8015ff:
mov dl, byte ptr [esi + 023h]
and edx, 0Fh
shl edx, 8
cmp edx, 0600h
jne short loc_80166e
mov edi, 1
xor eax, eax
shl edi, cl
mov byte ptr [esp + 013h], 0FFh
test edi, edi
db 0Fh,08Eh,078h,01h,00h,00h ; jle 0x80179e
mov ecx, dword ptr [esp + 0428h]
lea edx, [esp + 020h]
mov ebp, dword ptr [ecx + 018h]
lea ecx, [ebp + 2]
sub ebp, edx
loc_801639:
lea edx, [ebp + eax*4]
xor ebx, ebx
add ecx, 4
mov bl, byte ptr [esp + edx*1 + 020h]
xor edx, edx
mov dl, byte ptr [ecx - 5]
or ebx, 0FFFFFF00h
shl ebx, 8
or ebx, edx
xor edx, edx
mov dl, byte ptr [ecx - 4]
shl ebx, 8
or ebx, edx
mov dword ptr [esp + eax*4 + 020h], ebx
inc eax
cmp eax, edi
jl short loc_801639
db 0E9h,030h,01h,00h,00h ; jmp 0x80179e
loc_80166e:
cmp edx, 0500h
jne short loc_8016d0
mov ebp, 1
xor eax, eax
shl ebp, cl
mov byte ptr [esp + 013h], 0
test ebp, ebp
db 0Fh,08Eh,012h,01h,00h,00h ; jle 0x80179e
mov ecx, dword ptr [esp + 0428h]
lea edx, [esp + 020h]
mov ecx, dword ptr [ecx + 018h]
lea edi, [ecx + 1]
sub ecx, edx
loc_80169f:
lea edx, [ecx + eax*4]
xor ebx, ebx
add edi, 4
mov bl, byte ptr [esp + edx*1 + 020h]
xor edx, edx
mov bh, byte ptr [edi - 2]
mov dl, byte ptr [edi - 4]
shl ebx, 8
or ebx, edx
xor edx, edx
mov dl, byte ptr [edi - 3]
shl ebx, 8
or ebx, edx
mov dword ptr [esp + eax*4 + 020h], ebx
inc eax
cmp eax, ebp
jl short loc_80169f
db 0E9h,0CEh,00h,00h,00h ; jmp 0x80179e
loc_8016d0:
mov edi, dword ptr [eax + 018h]
xor ebp, ebp
lea eax, [edi - 015h]
cmp eax, 060h
db 077h,076h ; ja 0x801753
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x801904]
dd offset loc_801904
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x8018c4]
dd offset loc_8018c4
loc_8016ec:
mov ebp, offset _D3D9ConvR8G8B8A8ToR5G5B5
jmp short loc_801753
loc_8016f3:
mov ebp, offset _D3D9ConvR8G8B8A8ToR5G6B5
jmp short loc_801753
loc_8016fa:
mov ebp, offset _D3D9ConvR8G8B8A8ToA1R5G5B5
jmp short loc_801753
loc_801701:
mov ebp, offset _D3D9ConvR8G8B8A8ToA4R4G4B4
jmp short loc_801753
loc_801708:
mov ebp, offset _D3D9ConvR8G8B8A8ToA8R3G3B2
jmp short loc_801753
loc_80170f:
mov ebp, offset _D3D9ConvR8G8B8A8ToL8
jmp short loc_801753
loc_801716:
mov ebp, offset _D3D9ConvR8G8B8A8ToX8R8G8B8
jmp short loc_801753
loc_80171d:
mov ebp, offset _D3D9ConvR8G8B8A8ToA8R8G8B8
jmp short loc_801753
loc_801724:
mov ebp, offset _D3D9ConvR8G8B8A8ToR4G4B4
jmp short loc_801753
loc_80172b:
mov ebp, offset _D3D9ConvR8G8B8A8ToA8L8
jmp short loc_801753
loc_801732:
mov ebp, offset _D3D9ConvR8G8B8A8ToL16
jmp short loc_801753
loc_801739:
mov ebp, offset _D3D9ConvR8G8B8A8ToV8U8
jmp short loc_801753
loc_801740:
mov ebp, offset _D3D9ConvR8G8B8A8ToL6V5U5
jmp short loc_801753
loc_801747:
mov ebp, offset _D3D9ConvR8G8B8A8ToA8B8G8R8
jmp short loc_801753
loc_80174e:
mov ebp, offset _D3D9ConvR8G8B8A8ToX8B8G8R8
loc_801753:
mov al, byte ptr [edi*4 + __rwD3D9PixelFormatInfo]
mov edx, 1
shl edx, cl
xor edi, edi
mov byte ptr [esp + 013h], al
test edx, edx
jle short loc_80179e
loc_80176b:
mov eax, dword ptr [esp + 0428h]
lea ebx, [edi*4]
mov eax, dword ptr [eax + 018h]
add eax, ebx
push eax
call ebp
mov dword ptr [esp + ebx*1 + 024h], eax
mov eax, dword ptr [esp + 042Ch]
mov edx, 1
add esp, 4
mov ecx, dword ptr [eax + 0Ch]
inc edi
shl edx, cl
cmp edi, edx
jl short loc_80176b
loc_80179e:
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
jle short loc_8017ec
mov edx, dword ptr [esi + 0Ch]
mov ebx, dword ptr [esp + 0428h]
loc_8017b1:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
imul eax, ebp
add eax, ecx
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov edi, dword ptr [esi + 4]
add ecx, edi
xor edi, edi
test edx, edx
jle short loc_8017e4
loc_8017cd:
xor edx, edx
add ecx, 4
mov dl, byte ptr [eax]
inc eax
inc edi
mov edx, dword ptr [esp + edx*4 + 020h]
mov dword ptr [ecx - 4], edx
mov edx, dword ptr [esi + 0Ch]
cmp edi, edx
jl short loc_8017cd
loc_8017e4:
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
jl short loc_8017b1
loc_8017ec:
cmp byte ptr [esp + 013h], 0FFh
db 0Fh,083h,051h,0FCh,0FFh,0FFh ; jae 0x801448
loc_8017f7:
mov eax, dword ptr [esp + 01Ch]
mov byte ptr [eax + 8], 1
mov eax, dword ptr [esi]
cmp esi, eax
db 0Fh,084h,047h,0FCh,0FFh,0FFh ; je 0x801450
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
pop edi
pop esi
pop ebp
mov byte ptr [eax + ecx*1 + 8], 1
pop ebx
add esp, 0410h
ret
nop
loc_801820:
dd offset loc_80153f
dd offset loc_801535
dd offset loc_801500
dd offset loc_8014f3
dd offset loc_80150d
dd offset loc_801517
dd offset loc_801521
dd offset loc_801549
dd offset loc_80157b
dd offset loc_801585
dd offset loc_80152b
dd offset loc_801553
dd offset loc_801567
dd offset loc_801571
dd offset loc_80155d
dd offset loc_80158d
loc_801860:
db 00h,01h,02h,03h,04h,05h,0Fh,0Fh,06h,07h,0Fh,08h,09h,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Ah,0Bh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Ch,0Dh,09h,08h,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Eh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Ch,08Dh,049h,00h
loc_8018c4:
dd offset loc_80171d
dd offset loc_801716
dd offset loc_8016f3
dd offset loc_8016ec
dd offset loc_8016fa
dd offset loc_801701
dd offset loc_801708
dd offset loc_801724
dd offset loc_801747
dd offset loc_80174e
dd offset loc_80170f
dd offset loc_80172b
dd offset loc_801739
dd offset loc_801740
dd offset loc_801732
dd offset loc_801753
loc_801904:
db 00h,01h,02h,03h,04h,05h,0Fh,0Fh,06h,07h,0Fh,08h,09h,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Ah,0Bh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Ch,0Dh,09h,08h,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Eh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Ch,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
