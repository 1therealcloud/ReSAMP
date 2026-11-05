.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?prepare_for_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ccb79
public loc_5ccba4
public loc_5ccbb6
public loc_5ccbc7
public loc_5ccbf7
public loc_5ccc1c
public loc_5ccc3e
public loc_5ccc8b
.text segment byte public use32 'CODE'
?prepare_for_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 0180h]
mov al, byte ptr [edi + 8]
test al, al
je short loc_5ccb79
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 030h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
jmp near ptr loc_5ccc3e
loc_5ccb79:
mov al, byte ptr [esi + 04Ah]
test al, al
je short loc_5ccbc7
mov eax, dword ptr [esi + 074h]
test eax, eax
jne short loc_5ccbc7
mov al, byte ptr [esi + 050h]
test al, al
je short loc_5ccba4
mov al, byte ptr [esi + 05Ah]
test al, al
je short loc_5ccba4
mov edx, dword ptr [edi + 018h]
mov dword ptr [esi + 01A8h], edx
mov byte ptr [edi + 8], 1
jmp short loc_5ccbc7
loc_5ccba4:
mov al, byte ptr [esi + 058h]
test al, al
je short loc_5ccbb6
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 01A8h], eax
jmp short loc_5ccbc7
loc_5ccbb6:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 02Eh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5ccbc7:
mov eax, dword ptr [esi + 019Ch]
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0188h]
push esi
call dword ptr [ecx + 8]
mov al, byte ptr [esi + 041h]
add esp, 8
test al, al
jne short loc_5ccc3e
mov al, byte ptr [edi + 010h]
test al, al
jne short loc_5ccbf7
mov edx, dword ptr [esi + 01A4h]
push esi
call dword ptr [edx]
add esp, 4
loc_5ccbf7:
mov eax, dword ptr [esi + 01A0h]
push esi
call dword ptr [eax]
mov al, byte ptr [esi + 04Ah]
add esp, 4
test al, al
je short loc_5ccc1c
mov ecx, dword ptr [esi + 01A8h]
xor edx, edx
mov dl, byte ptr [edi + 8]
push edx
push esi
call dword ptr [ecx]
add esp, 8
loc_5ccc1c:
mov cl, byte ptr [edi + 8]
mov eax, dword ptr [esi + 018Ch]
neg cl
sbb ecx, ecx
and ecx, 3
push ecx
push esi
call dword ptr [eax]
mov edx, dword ptr [esi + 0184h]
push 0
push esi
call dword ptr [edx]
add esp, 010h
loc_5ccc3e:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5ccc8b
mov ecx, dword ptr [edi + 0Ch]
mov dword ptr [eax + 0Ch], ecx
mov cl, byte ptr [edi + 8]
mov eax, dword ptr [esi + 8]
xor edx, edx
test cl, cl
mov ecx, dword ptr [edi + 0Ch]
setne dl
inc edx
add edx, ecx
mov dword ptr [eax + 010h], edx
mov al, byte ptr [esi + 040h]
test al, al
je short loc_5ccc8b
mov ecx, dword ptr [esi + 0190h]
mov al, byte ptr [ecx + 011h]
test al, al
jne short loc_5ccc8b
mov cl, byte ptr [esi + 05Ah]
mov eax, dword ptr [esi + 8]
xor edx, edx
test cl, cl
mov ecx, dword ptr [eax + 010h]
setne dl
inc edx
add ecx, edx
mov dword ptr [eax + 010h], ecx
loc_5ccc8b:
pop edi
pop esi
ret
db 090h,090h
.text ends
end
