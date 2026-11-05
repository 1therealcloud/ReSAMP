.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jdiv_round_up@D3DX@@YGJJJ@Z:near
public ?initial_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca2b1
public loc_5ca2c7
public loc_5ca2ec
public loc_5ca316
public loc_5ca340
public loc_5ca357
public loc_5ca368
public loc_5ca377
public loc_5ca38b
public loc_5ca39c
public loc_5ca3c0
public loc_5ca445
public loc_5ca485
.text segment byte public use32 'CODE'
?initial_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov ecx, dword ptr [esi + 020h]
mov eax, 0FFDCh
cmp ecx, eax
jg short loc_5ca2b1
cmp dword ptr [esi + 01Ch], eax
jle short loc_5ca2c7
loc_5ca2b1:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 029h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5ca2c7:
cmp dword ptr [esi + 0C0h], 8
je short loc_5ca2ec
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 0Fh
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 0C0h]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5ca2ec:
mov ecx, dword ptr [esi + 024h]
mov eax, 4
cmp ecx, eax
jle short loc_5ca316
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 01Ah
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 024h]
mov dword ptr [ecx + 018h], edx
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5ca316:
mov ecx, dword ptr [esi + 024h]
mov eax, 1
push ebp
xor ebp, ebp
test ecx, ecx
mov dword ptr [esi + 0110h], eax
mov dword ptr [esi + 0114h], eax
mov eax, dword ptr [esi + 0C4h]
push edi
jle short loc_5ca39c
lea edi, [eax + 0Ch]
jmp short loc_5ca340
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ca340:
mov eax, dword ptr [edi - 4]
test eax, eax
jle short loc_5ca357
cmp eax, 4
jg short loc_5ca357
mov eax, dword ptr [edi]
test eax, eax
jle short loc_5ca357
cmp eax, 4
jle short loc_5ca368
loc_5ca357:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 012h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5ca368:
mov eax, dword ptr [esi + 0110h]
mov ecx, dword ptr [edi - 4]
cmp eax, ecx
jg short loc_5ca377
mov eax, ecx
loc_5ca377:
mov dword ptr [esi + 0110h], eax
mov eax, dword ptr [esi + 0114h]
mov ecx, dword ptr [edi]
cmp eax, ecx
jg short loc_5ca38b
mov eax, ecx
loc_5ca38b:
mov dword ptr [esi + 0114h], eax
mov eax, dword ptr [esi + 024h]
inc ebp
add edi, 054h
cmp ebp, eax
jl short loc_5ca340
loc_5ca39c:
mov ecx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 0C4h]
xor ebp, ebp
test ecx, ecx
mov dword ptr [esi + 0118h], 8
jle near ptr loc_5ca445
lea edi, [eax + 01Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5ca3c0:
mov eax, dword ptr [edi - 014h]
mov dword ptr [edi + 8], 8
imul eax, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 0110h]
shl edx, 3
push edx
push eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov edx, dword ptr [edi - 010h]
mov dword ptr [edi], eax
imul edx, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 0114h]
shl ecx, 3
push ecx
push edx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov ecx, dword ptr [edi - 014h]
mov dword ptr [edi + 4], eax
imul ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 0110h]
push eax
push ecx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov dword ptr [edi + 0Ch], eax
mov eax, dword ptr [edi - 010h]
imul eax, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 0114h]
push edx
push eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
add esp, 020h
mov dword ptr [edi + 010h], eax
mov byte ptr [edi + 014h], 1
mov dword ptr [edi + 030h], 0
mov eax, dword ptr [esi + 024h]
inc ebp
add edi, 054h
cmp ebp, eax
jl near ptr loc_5ca3c0
loc_5ca445:
mov ecx, dword ptr [esi + 0114h]
mov edx, dword ptr [esi + 020h]
shl ecx, 3
push ecx
push edx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov ecx, dword ptr [esi + 024h]
add esp, 8
mov dword ptr [esi + 011Ch], eax
mov eax, dword ptr [esi + 0124h]
cmp eax, ecx
pop edi
pop ebp
jl short loc_5ca485
mov al, byte ptr [esi + 0C8h]
test al, al
jne short loc_5ca485
mov ecx, dword ptr [esi + 0190h]
mov byte ptr [ecx + 010h], 0
ret
loc_5ca485:
mov edx, dword ptr [esi + 0190h]
mov byte ptr [edx + 010h], 1
ret
.text ends
end
