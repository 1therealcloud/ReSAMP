.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jdiv_round_up@D3DX@@YGJJJ@Z:near
public ?initial_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c644c
public loc_5c645d
public loc_5c646e
public loc_5c6484
public loc_5c64a3
public loc_5c64cd
public loc_5c64f0
public loc_5c6507
public loc_5c6518
public loc_5c6527
public loc_5c653b
public loc_5c654c
public loc_5c6560
public loc_5c65dc
.text segment byte public use32 'CODE'
?initial_setup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
mov eax, dword ptr [esi + 020h]
test eax, eax
jbe short loc_5c644c
mov eax, dword ptr [esi + 01Ch]
test eax, eax
jbe short loc_5c644c
mov eax, dword ptr [esi + 03Ch]
test eax, eax
jle short loc_5c644c
mov eax, dword ptr [esi + 024h]
test eax, eax
jg short loc_5c645d
loc_5c644c:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 020h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c645d:
mov ecx, dword ptr [esi + 020h]
mov eax, 0FFDCh
cmp ecx, eax
jg short loc_5c646e
cmp dword ptr [esi + 01Ch], eax
jle short loc_5c6484
loc_5c646e:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 029h
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], eax
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c6484:
cmp dword ptr [esi + 038h], 8
je short loc_5c64a3
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Fh
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 038h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c64a3:
mov ecx, dword ptr [esi + 03Ch]
mov eax, 4
cmp ecx, eax
jle short loc_5c64cd
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 01Ah
mov edx, dword ptr [esi]
mov ecx, dword ptr [esi + 03Ch]
mov dword ptr [edx + 018h], ecx
mov edx, dword ptr [esi]
mov dword ptr [edx + 01Ch], eax
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c64cd:
mov ecx, dword ptr [esi + 03Ch]
mov eax, dword ptr [esi + 044h]
push ebx
push ebp
mov ebx, 1
xor ebp, ebp
test ecx, ecx
push edi
mov dword ptr [esi + 0D8h], ebx
mov dword ptr [esi + 0DCh], ebx
jle short loc_5c654c
lea edi, [eax + 0Ch]
loc_5c64f0:
mov eax, dword ptr [edi - 4]
test eax, eax
jle short loc_5c6507
cmp eax, 4
jg short loc_5c6507
mov eax, dword ptr [edi]
test eax, eax
jle short loc_5c6507
cmp eax, 4
jle short loc_5c6518
loc_5c6507:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 012h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5c6518:
mov eax, dword ptr [esi + 0D8h]
mov ecx, dword ptr [edi - 4]
cmp eax, ecx
jg short loc_5c6527
mov eax, ecx
loc_5c6527:
mov dword ptr [esi + 0D8h], eax
mov eax, dword ptr [esi + 0DCh]
mov ecx, dword ptr [edi]
cmp eax, ecx
jg short loc_5c653b
mov eax, ecx
loc_5c653b:
mov dword ptr [esi + 0DCh], eax
mov eax, dword ptr [esi + 03Ch]
inc ebp
add edi, 054h
cmp ebp, eax
jl short loc_5c64f0
loc_5c654c:
mov ecx, dword ptr [esi + 03Ch]
mov eax, dword ptr [esi + 044h]
xor ebp, ebp
test ecx, ecx
jle near ptr loc_5c65dc
lea edi, [eax + 024h]
nop
loc_5c6560:
mov ecx, dword ptr [edi - 01Ch]
mov dword ptr [edi - 020h], ebp
mov dword ptr [edi], 8
imul ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 0D8h]
shl eax, 3
push eax
push ecx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov dword ptr [edi - 8], eax
mov eax, dword ptr [edi - 018h]
imul eax, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 0DCh]
shl edx, 3
push edx
push eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov edx, dword ptr [edi - 01Ch]
mov dword ptr [edi - 4], eax
imul edx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 0D8h]
push ecx
push edx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
mov ecx, dword ptr [edi - 018h]
mov dword ptr [edi + 4], eax
imul ecx, dword ptr [esi + 020h]
mov eax, dword ptr [esi + 0DCh]
push eax
push ecx
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
add esp, 020h
mov dword ptr [edi + 8], eax
mov byte ptr [edi + 0Ch], bl
mov eax, dword ptr [esi + 03Ch]
inc ebp
add edi, 054h
cmp ebp, eax
jl short loc_5c6560
loc_5c65dc:
mov edx, dword ptr [esi + 0DCh]
mov eax, dword ptr [esi + 020h]
shl edx, 3
push edx
push eax
call near ptr ?jdiv_round_up@D3DX@@YGJJJ@Z
add esp, 8
pop edi
pop ebp
mov dword ptr [esi + 0E0h], eax
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
