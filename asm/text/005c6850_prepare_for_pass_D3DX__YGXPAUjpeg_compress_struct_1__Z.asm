.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?per_scan_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?select_scan_parameters@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?prepare_for_pass@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c6884
public loc_5c68ba
public loc_5c68ce
public loc_5c68fb
public loc_5c6911
public loc_5c6933
public loc_5c6967
public loc_5c69b7
public loc_5c69d9
.text segment byte public use32 'CODE'
?prepare_for_pass@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 013Ch]
mov eax, dword ptr [edi + 010h]
sub eax, 0
je near ptr loc_5c6933
dec eax
je short loc_5c6884
dec eax
je short loc_5c68ba
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 030h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
jmp near ptr loc_5c69b7
loc_5c6884:
call near ptr ?select_scan_parameters@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
call near ptr ?per_scan_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov eax, dword ptr [esi + 012Ch]
test eax, eax
jne short loc_5c6911
mov eax, dword ptr [esi + 0134h]
test eax, eax
je short loc_5c6911
mov al, byte ptr [esi + 0B1h]
test al, al
jne short loc_5c6911
mov eax, dword ptr [edi + 014h]
inc eax
mov dword ptr [edi + 010h], 2
mov dword ptr [edi + 014h], eax
loc_5c68ba:
mov al, byte ptr [esi + 0B2h]
test al, al
jne short loc_5c68ce
call near ptr ?select_scan_parameters@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
call near ptr ?per_scan_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
loc_5c68ce:
mov edx, dword ptr [esi + 015Ch]
push 0
push esi
call dword ptr [edx]
mov eax, dword ptr [esi + 0148h]
push 2
push esi
call dword ptr [eax]
mov eax, dword ptr [edi + 01Ch]
add esp, 010h
test eax, eax
jne short loc_5c68fb
mov ecx, dword ptr [esi + 014Ch]
push esi
call dword ptr [ecx + 4]
add esp, 4
loc_5c68fb:
mov edx, dword ptr [esi + 014Ch]
push esi
call dword ptr [edx + 8]
add esp, 4
mov byte ptr [edi + 0Ch], 0
jmp near ptr loc_5c69b7
loc_5c6911:
mov eax, dword ptr [esi + 015Ch]
push 1
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0148h]
push 2
push esi
call dword ptr [ecx]
add esp, 010h
mov byte ptr [edi + 0Ch], 0
jmp near ptr loc_5c69b7
loc_5c6933:
call near ptr ?select_scan_parameters@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
call near ptr ?per_scan_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov al, byte ptr [esi + 0B0h]
test al, al
jne short loc_5c6967
mov edx, dword ptr [esi + 0150h]
push esi
call dword ptr [edx]
mov eax, dword ptr [esi + 0154h]
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0144h]
push 0
push esi
call dword ptr [ecx]
add esp, 010h
loc_5c6967:
mov edx, dword ptr [esi + 0158h]
push esi
call dword ptr [edx]
mov eax, dword ptr [esi + 015Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 0B2h]
push ecx
push esi
call dword ptr [eax]
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [esi + 0148h]
xor eax, eax
cmp ecx, 1
setle al
dec eax
and eax, 3
push eax
push esi
call dword ptr [edx]
mov ecx, dword ptr [esi + 0140h]
push 0
push esi
call dword ptr [ecx]
mov al, byte ptr [esi + 0B2h]
add esp, 01Ch
test al, al
sete dl
mov byte ptr [edi + 0Ch], dl
loc_5c69b7:
mov ecx, dword ptr [edi + 018h]
mov eax, dword ptr [edi + 014h]
dec ecx
cmp eax, ecx
sete dl
mov byte ptr [edi + 0Dh], dl
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_5c69d9
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [edi + 018h]
mov dword ptr [eax + 010h], ecx
loc_5c69d9:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
