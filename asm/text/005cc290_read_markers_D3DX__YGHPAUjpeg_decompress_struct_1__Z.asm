.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?first_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?get_dht@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?get_dqt@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?get_dri@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z:near
extern ?get_soi@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?get_sos@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern ?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public ?read_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cc2a0
public loc_5cc2bb
public loc_5cc2c0
public loc_5cc2c7
public loc_5cc2ea
public loc_5cc2f7
public loc_5cc2fd
public loc_5cc312
public loc_5cc32a
public loc_5cc342
public loc_5cc35a
public loc_5cc381
public loc_5cc39d
public loc_5cc3b7
public loc_5cc3d3
public loc_5cc3f7
public loc_5cc417
public loc_5cc441
public loc_5cc45d
public loc_5cc479
public loc_5cc484
public loc_5cc4a0
public loc_5cc4c4
public loc_5cc504
.text segment byte public use32 'CODE'
?read_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
xor ebx, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5cc2a0:
cmp dword ptr [esi + 017Ch], ebx
jne short loc_5cc2c7
mov eax, dword ptr [esi + 0194h]
cmp byte ptr [eax + 0Ch], bl
push esi
jne short loc_5cc2bb
call near ptr ?first_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
jmp short loc_5cc2c0
loc_5cc2bb:
call near ptr ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
loc_5cc2c0:
add esp, 4
test al, al
db 074h,030h ; je 0x5cc2f7
loc_5cc2c7:
mov eax, dword ptr [esi + 017Ch]
lea ecx, [eax - 1]
cmp ecx, 0FDh
db 0Fh,087h,081h,01h,00h,00h ; ja 0x5cc45d
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x5cc504]
dd offset loc_5cc504
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5cc4c4]
dd offset loc_5cc4c4
loc_5cc2ea:
call near ptr ?get_soi@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
test al, al
jne near ptr loc_5cc479
loc_5cc2f7:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_5cc2fd:
xor cl, cl
xor al, al
call near ptr ?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z
test al, al
je short loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0EBh,08Eh ; jmp 0x5cc2a0
loc_5cc312:
xor cl, cl
mov al, 1
call near ptr ?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z
test al, al
je short loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,076h,0FFh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc32a:
mov cl, 1
xor al, al
call near ptr ?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z
test al, al
je short loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,05Eh,0FFh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc342:
mov cl, 1
mov al, cl
call near ptr ?get_sof@D3DX@@YGHPAUjpeg_decompress_struct@1@HH@Z
test al, al
je short loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,046h,0FFh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc35a:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 03Ch
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 017Ch]
mov dword ptr [eax + 018h], ecx
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
mov dword ptr [esi + 017Ch], ebx
db 0E9h,01Fh,0FFh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc381:
push esi
call near ptr ?get_dht@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
add esp, 4
test al, al
je near ptr loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,03h,0FFh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc39d:
mov edi, esi
call near ptr ?get_dqt@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
test al, al
je near ptr loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,0E9h,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc3b7:
push esi
call near ptr ?get_dri@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
add esp, 4
test al, al
je near ptr loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,0CDh,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc3d3:
mov ecx, dword ptr [esi + 0194h]
push esi
call dword ptr [ecx + eax*4 - 0364h]
add esp, 4
test al, al
je near ptr loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,0A9h,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc3f7:
mov edx, dword ptr [esi + 0194h]
push esi
call dword ptr [edx + 018h]
add esp, 4
test al, al
je near ptr loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,089h,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc417:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 05Ch
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 017Ch]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
add esp, 8
mov dword ptr [esi + 017Ch], ebx
db 0E9h,05Fh,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc441:
push esi
call near ptr ?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
add esp, 4
test al, al
je near ptr loc_5cc2f7
mov dword ptr [esi + 017Ch], ebx
db 0E9h,043h,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc45d:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 044h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 017Ch]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cc479:
mov dword ptr [esi + 017Ch], ebx
db 0E9h,01Ch,0FEh,0FFh,0FFh ; jmp 0x5cc2a0
loc_5cc484:
call near ptr ?get_sos@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
test al, al
je near ptr loc_5cc2f7
pop edi
mov dword ptr [esi + 017Ch], ebx
pop esi
mov eax, 1
pop ebx
ret
loc_5cc4a0:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 055h
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
add esp, 8
pop edi
mov dword ptr [esi + 017Ch], ebx
pop esi
mov eax, 2
pop ebx
ret
nop
loc_5cc4c4:
dd offset loc_5cc417
dd offset loc_5cc2fd
dd offset loc_5cc312
dd offset loc_5cc35a
dd offset loc_5cc381
dd offset loc_5cc32a
dd offset loc_5cc342
dd offset loc_5cc441
dd offset loc_5cc2ea
dd offset loc_5cc4a0
dd offset loc_5cc484
dd offset loc_5cc39d
dd offset loc_5cc3b7
dd offset loc_5cc3d3
dd offset loc_5cc3f7
dd offset loc_5cc45d
loc_5cc504:
db 00h,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,01h
db 01h,02h,03h,04h,03h,03h,03h,03h,05h,06h,03h,07h,03h,03h,03h,00h
db 00h,00h,00h,00h,00h,00h,00h,08h,09h,0Ah,0Bh,07h,0Ch,0Fh,0Fh,0Dh
db 0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Dh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Eh,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
