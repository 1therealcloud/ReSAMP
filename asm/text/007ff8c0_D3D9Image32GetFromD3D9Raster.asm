.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9ConvA1R5G5B5ToR8G8B8A8:near
extern _D3D9ConvA4L4ToR8G8B8A8:near
extern _D3D9ConvA4R4G4B4ToR8G8B8A8:near
extern _D3D9ConvA8B8G8R8ToR8G8B8A8:near
extern _D3D9ConvA8L8ToR8G8B8A8:near
extern _D3D9ConvA8R3G3B2ToR8G8B8A8_0:near
extern _D3D9ConvA8R8G8B8ToR8G8B8A8:near
extern _D3D9ConvA8ToR8G8B8A8:near
extern _D3D9ConvL16ToR8G8B8A8:near
extern _D3D9ConvL6V5U5ToR8G8B8A8_0:near
extern _D3D9ConvL8ToR8G8B8A8:near
extern _D3D9ConvR3G3B2ToR8G8B8A8:near
extern _D3D9ConvR5G5B5ToR8G8B8A8:near
extern _D3D9ConvR5G6B5ToR8G8B8A8:near
extern _D3D9ConvV8U8ToR8G8B8A8_0:near
extern _D3D9ConvX4R4G4B4ToR8G8B8A8:near
extern _D3D9ConvX8B8G8R8ToR8G8B8A8:near
extern _D3D9ConvX8R8G8B8ToR8G8B8A8_0:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __RwD3D9RasterExtOffset:byte
public _D3D9Image32GetFromD3D9Raster
public loc_7ff8f4
public loc_7ff8fb
public loc_7ff902
public loc_7ff909
public loc_7ff910
public loc_7ff917
public loc_7ff91e
public loc_7ff925
public loc_7ff92c
public loc_7ff933
public loc_7ff93a
public loc_7ff941
public loc_7ff948
public loc_7ff94f
public loc_7ff956
public loc_7ff95d
public loc_7ff964
public loc_7ff96b
public loc_7ff970
public loc_7ff98e
public loc_7ff9a1
public loc_7ff9a5
public loc_7ff9c4
public loc_7ff9f6
public loc_7ffa09
public loc_7ffa0d
public loc_7ffa2e
public loc_7ffa63
public loc_7ffa72
public loc_7ffa76
public loc_7ffa97
public loc_7ffac9
public loc_7ffaec
public loc_7ffaf4
public loc_7ffb40
public loc_7ffba4
public loc_7ffbb4
.text segment byte public use32 'CODE'
_D3D9Image32GetFromD3D9Raster:
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
xor ebp, ebp
mov eax, dword ptr [ebx]
push esi
push edi
mov eax, dword ptr [eax + ecx*1 + 018h]
add eax, -015h
cmp eax, 060h
db 0Fh,087h,08Bh,00h,00h,00h ; ja 0x7ff970
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x7ffb40]
dd offset loc_7ffb40
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x7ffaf4]
dd offset loc_7ffaf4
loc_7ff8f4:
mov ebp, offset _D3D9ConvR5G5B5ToR8G8B8A8
jmp short loc_7ff970
loc_7ff8fb:
mov ebp, offset _D3D9ConvR5G6B5ToR8G8B8A8
jmp short loc_7ff970
loc_7ff902:
mov ebp, offset _D3D9ConvA1R5G5B5ToR8G8B8A8
jmp short loc_7ff970
loc_7ff909:
mov ebp, offset _D3D9ConvA4R4G4B4ToR8G8B8A8
jmp short loc_7ff970
loc_7ff910:
mov ebp, offset _D3D9ConvL8ToR8G8B8A8
jmp short loc_7ff970
loc_7ff917:
mov ebp, offset _D3D9ConvA8ToR8G8B8A8
jmp short loc_7ff970
loc_7ff91e:
mov ebp, offset _D3D9ConvX8R8G8B8ToR8G8B8A8_0
jmp short loc_7ff970
loc_7ff925:
mov ebp, offset _D3D9ConvA8R8G8B8ToR8G8B8A8
jmp short loc_7ff970
loc_7ff92c:
mov ebp, offset _D3D9ConvA8R3G3B2ToR8G8B8A8_0
jmp short loc_7ff970
loc_7ff933:
mov ebp, offset _D3D9ConvR3G3B2ToR8G8B8A8
jmp short loc_7ff970
loc_7ff93a:
mov ebp, offset _D3D9ConvX4R4G4B4ToR8G8B8A8
jmp short loc_7ff970
loc_7ff941:
mov ebp, offset _D3D9ConvA4L4ToR8G8B8A8
jmp short loc_7ff970
loc_7ff948:
mov ebp, offset _D3D9ConvA8L8ToR8G8B8A8
jmp short loc_7ff970
loc_7ff94f:
mov ebp, offset _D3D9ConvL16ToR8G8B8A8
jmp short loc_7ff970
loc_7ff956:
mov ebp, offset _D3D9ConvV8U8ToR8G8B8A8_0
jmp short loc_7ff970
loc_7ff95d:
mov ebp, offset _D3D9ConvL6V5U5ToR8G8B8A8_0
jmp short loc_7ff970
loc_7ff964:
mov ebp, offset _D3D9ConvA8B8G8R8ToR8G8B8A8
jmp short loc_7ff970
loc_7ff96b:
mov ebp, offset _D3D9ConvX8B8G8R8ToR8G8B8A8
loc_7ff970:
mov eax, dword ptr [ebx + 014h]
add eax, -4
cmp eax, 01Ch
db 0Fh,087h,04Ah,01h,00h,00h ; ja 0x7ffac9
xor ecx, ecx
db 08Ah,088h ; mov cl, byte ptr [eax + 0x7ffbb4]
dd offset loc_7ffbb4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7ffba4]
dd offset loc_7ffba4
loc_7ff98e:
mov ecx, dword ptr [ebx + 010h]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 020h], eax
jle near ptr loc_7ffaec
jmp short loc_7ff9a5
loc_7ff9a1:
mov eax, dword ptr [esp + 020h]
loc_7ff9a5:
mov esi, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebx + 4]
imul esi, eax
add esi, ecx
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ebx + 0Ch]
mov edi, dword ptr [ecx + 010h]
mov dword ptr [esp + 010h], edx
imul edi, eax
add edi, dword ptr [ecx + 014h]
loc_7ff9c4:
xor eax, eax
mov al, byte ptr [esi]
push eax
push edi
call ebp
mov eax, dword ptr [esp + 018h]
add esp, 8
inc esi
add edi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_7ff9c4
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl short loc_7ff9a1
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff9f6:
mov ecx, dword ptr [ebx + 010h]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 020h], eax
jle near ptr loc_7ffaec
jmp short loc_7ffa0d
loc_7ffa09:
mov eax, dword ptr [esp + 020h]
loc_7ffa0d:
mov esi, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebx + 4]
imul esi, eax
add esi, ecx
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [ecx + 010h]
imul edi, eax
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [ebx + 0Ch]
add edi, eax
mov dword ptr [esp + 010h], ecx
loc_7ffa2e:
xor edx, edx
mov dx, word ptr [esi]
push edx
push edi
call ebp
mov eax, dword ptr [esp + 018h]
add esp, 8
add esi, 2
add edi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_7ffa2e
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl short loc_7ffa09
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ffa63:
mov ecx, dword ptr [ebx + 010h]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 020h], eax
jle short loc_7ffaec
jmp short loc_7ffa76
loc_7ffa72:
mov eax, dword ptr [esp + 020h]
loc_7ffa76:
mov esi, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebx + 4]
imul esi, eax
add esi, ecx
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [ecx + 010h]
imul edi, eax
mov eax, dword ptr [ecx + 014h]
add edi, eax
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [esp + 010h], eax
loc_7ffa97:
mov ecx, dword ptr [esi]
push ecx
push edi
call ebp
mov eax, dword ptr [esp + 018h]
add esp, 8
add esi, 4
add edi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_7ffa97
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl short loc_7ffa72
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ffac9:
push 08000000Ch
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ffaec:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ffaf4:
dd offset loc_7ff925
dd offset loc_7ff91e
dd offset loc_7ff8fb
dd offset loc_7ff8f4
dd offset loc_7ff902
dd offset loc_7ff909
dd offset loc_7ff933
dd offset loc_7ff917
dd offset loc_7ff92c
dd offset loc_7ff93a
dd offset loc_7ff964
dd offset loc_7ff96b
dd offset loc_7ff910
dd offset loc_7ff948
dd offset loc_7ff941
dd offset loc_7ff956
dd offset loc_7ff95d
dd offset loc_7ff94f
dd offset loc_7ff970
loc_7ffb40:
db 00h,01h,02h,03h,04h,05h,06h,07h,08h,09h,012h,0Ah,0Bh,012h,012h,012h
db 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,0Ch,0Dh,0Eh
db 012h,012h,012h,012h,012h,012h,012h,0Fh,010h,0Bh,0Ah,012h,012h,012h,012h,012h
db 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,011h,012h,012h,012h
db 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h
db 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h
db 0Fh,08Dh,049h,00h
loc_7ffba4:
dd offset loc_7ff98e
dd offset loc_7ff9f6
dd offset loc_7ffa63
dd offset loc_7ffac9
loc_7ffbb4:
db 00h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,03h,01h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,02h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
