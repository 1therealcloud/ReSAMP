.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem10InsertMenuEhhPcS0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_
public loc_581e30
public loc_581e3c
public loc_581e49
public loc_581e60
public loc_581e6c
public loc_581e70
public loc_581e80
public loc_581e8c
public loc_581e90
public loc_581ea0
public loc_581eac
public loc_581eb0
public loc_581ec0
public loc_581ecc
public loc_581ed0
public loc_581ee0
public loc_581eec
public loc_581ef0
public loc_581f00
public loc_581f0c
public loc_581f10
public loc_581f20
public loc_581f2c
public loc_581f30
public loc_581f41
public loc_581f4d
public loc_581f54
public loc_581f65
public loc_581f71
public loc_581f78
public loc_581f90
public loc_581f9c
public loc_581fa3
public loc_581fb4
public loc_581fc0
public loc_581fc7
public loc_581fd8
public loc_581fe4
public loc_581fed
public loc_582002
public loc_582030
public loc_582042
public loc_582048
.text segment byte public use32 'CODE'
_ZN11CMenuSystem10InsertMenuEhhPcS0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
push ebx
push ebp
movzx ebp, byte ptr [esp + 010h]
xor ebx, ebx
cmp edx, ebx
push esi
push edi
lea eax, [eax*4 + _ZN11CMenuSystem9MenuInUseE]
je short loc_581e3c
mov esi, dword ptr [eax]
lea ecx, [ebp + ebp*4]
lea esi, [esi + ecx*2 + 03A4h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_581e30:
mov cl, byte ptr [edx]
inc edx
mov byte ptr [esi], cl
inc esi
db 03Ah,0CBh ; cmp cl, bl
jne short loc_581e30
jmp short loc_581e49
loc_581e3c:
mov ecx, dword ptr [eax]
lea edx, [ebp + ebp*4]
mov byte ptr [ecx + edx*2 + 03A4h], bl
loc_581e49:
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [eax]
mov ecx, ebp
imul ecx, ecx, 078h
cmp esi, ebx
je short loc_581e6c
lea edi, [edx + ecx*1 + 041h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_581e60:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581e60
jmp short loc_581e70
loc_581e6c:
mov byte ptr [edx + ecx*1 + 041h], bl
loc_581e70:
mov esi, dword ptr [esp + 024h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581e8c
lea edi, [edx + ecx*1 + 04Bh]
mov edi, edi
loc_581e80:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581e80
jmp short loc_581e90
loc_581e8c:
mov byte ptr [edx + ecx*1 + 04Bh], bl
loc_581e90:
mov esi, dword ptr [esp + 028h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581eac
lea edi, [edx + ecx*1 + 055h]
mov edi, edi
loc_581ea0:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581ea0
jmp short loc_581eb0
loc_581eac:
mov byte ptr [edx + ecx*1 + 055h], bl
loc_581eb0:
mov esi, dword ptr [esp + 02Ch]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581ecc
lea edi, [edx + ecx*1 + 05Fh]
mov edi, edi
loc_581ec0:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581ec0
jmp short loc_581ed0
loc_581ecc:
mov byte ptr [edx + ecx*1 + 05Fh], bl
loc_581ed0:
mov esi, dword ptr [esp + 030h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581eec
lea edi, [edx + ecx*1 + 069h]
mov edi, edi
loc_581ee0:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581ee0
jmp short loc_581ef0
loc_581eec:
mov byte ptr [edx + ecx*1 + 069h], bl
loc_581ef0:
mov esi, dword ptr [esp + 034h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581f0c
lea edi, [edx + ecx*1 + 073h]
mov edi, edi
loc_581f00:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581f00
jmp short loc_581f10
loc_581f0c:
mov byte ptr [edx + ecx*1 + 073h], bl
loc_581f10:
mov esi, dword ptr [esp + 038h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581f2c
lea edi, [edx + ecx*1 + 07Dh]
mov edi, edi
loc_581f20:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581f20
jmp short loc_581f30
loc_581f2c:
mov byte ptr [edx + ecx*1 + 07Dh], bl
loc_581f30:
mov esi, dword ptr [esp + 03Ch]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581f4d
lea edi, [edx + ecx*1 + 087h]
loc_581f41:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581f41
jmp short loc_581f54
loc_581f4d:
mov byte ptr [edx + ecx*1 + 087h], bl
loc_581f54:
mov esi, dword ptr [esp + 040h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581f71
lea edi, [edx + ecx*1 + 091h]
loc_581f65:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581f65
jmp short loc_581f78
loc_581f71:
mov byte ptr [edx + ecx*1 + 091h], bl
loc_581f78:
mov esi, dword ptr [esp + 044h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581f9c
lea edi, [edx + ecx*1 + 09Bh]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_581f90:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581f90
jmp short loc_581fa3
loc_581f9c:
mov byte ptr [edx + ecx*1 + 09Bh], bl
loc_581fa3:
mov esi, dword ptr [esp + 048h]
cmp esi, ebx
mov edx, dword ptr [eax]
je short loc_581fc0
lea edi, [edx + ecx*1 + 0A5h]
loc_581fb4:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
db 03Ah,0D3h ; cmp dl, bl
jne short loc_581fb4
jmp short loc_581fc7
loc_581fc0:
mov byte ptr [edx + ecx*1 + 0A5h], bl
loc_581fc7:
mov edx, dword ptr [esp + 04Ch]
cmp edx, ebx
je short loc_581fe4
mov esi, dword ptr [eax]
lea esi, [esi + ecx*1 + 0AFh]
loc_581fd8:
mov cl, byte ptr [edx]
inc edx
mov byte ptr [esi], cl
inc esi
db 03Ah,0CBh ; cmp cl, bl
jne short loc_581fd8
jmp short loc_581fed
loc_581fe4:
mov edx, dword ptr [eax]
mov byte ptr [edx + ecx*1 + 0AFh], bl
loc_581fed:
lea ecx, [ebp + ebp*2]
shl ecx, 4
add ecx, 02E4h
mov edx, 0Ch
or esi, 0FFFFFFFFh
loc_582002:
mov edi, dword ptr [eax]
mov dword ptr [ecx + edi*1 - 0C0h], esi
mov edi, dword ptr [eax]
mov dword ptr [ecx + edi*1], esi
add ecx, 4
dec edx
jne short loc_582002
cmp byte ptr [esp + 018h], bl
jne short loc_582048
mov ecx, dword ptr [eax]
xor dl, dl
mov byte ptr [ecx + 03F6h], bl
xor esi, esi
mov edi, 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_582030:
mov ecx, dword ptr [eax]
inc dl
cmp byte ptr [ecx + esi*1 + 041h], bl
je short loc_582042
add byte ptr [ecx + 03F6h], dl
xor dl, dl
loc_582042:
add esi, 0Ah
dec edi
jne short loc_582030
loc_582048:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h
.text ends
end
