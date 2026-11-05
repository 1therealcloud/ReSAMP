.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f7800
public loc_5f7820
public loc_5f7850
public loc_5f7871
public loc_5f7880
public loc_5f7893
public loc_5f7899
public loc_5f78b8
public loc_5f78c7
public loc_5f78d6
public loc_5f78e1
public loc_5f78f4
.text segment byte public use32 'CODE'
sub_5f7800:
sub esp, 0A8h
push ebx
push ebp
mov ebp, ecx
mov edx, dword ptr [ebp]
push esi
push edi
mov dword ptr [esp + 010h], ebp
add edx, 8
lea eax, [esp + 020h]
mov ecx, 8
nop
loc_5f7820:
xor esi, esi
mov dword ptr [eax - 8], esi
mov dword ptr [eax - 4], esi
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], esi
mov byte ptr [eax + 8], 0
add eax, 014h
dec ecx
jne short loc_5f7820
lea ecx, [esp + 01Ch]
lea ebx, [edx + 4]
lea edi, [ebp + 014Ch]
mov dword ptr [esp + 014h], 8
loc_5f7850:
mov eax, dword ptr [edi]
mov esi, dword ptr [ebx]
cmp esi, eax
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx - 4], eax
mov dword ptr [ecx], edx
je short loc_5f7899
mov edx, dword ptr [esp + 010h]
xor ebp, ebp
xor eax, eax
mov dword ptr [ecx - 4], esi
add edx, 014Ch
loc_5f7871:
cmp dword ptr [edx], esi
je short loc_5f7880
inc eax
add edx, 014h
cmp eax, 8
jl short loc_5f7871
jmp short loc_5f7893
loc_5f7880:
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 010h]
mov ebp, dword ptr [eax + edx*4 + 0150h]
add eax, 014Ch
loc_5f7893:
mov dword ptr [ecx], ebp
mov ebp, dword ptr [esp + 010h]
loc_5f7899:
mov eax, dword ptr [esp + 014h]
add ebx, 4
add edi, 014h
add ecx, 014h
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_5f7850
lea esi, [ebp + 0150h]
mov ebx, 8
loc_5f78b8:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5f78f4
mov edi, dword ptr [esi - 4]
xor eax, eax
lea edx, [esp + 018h]
loc_5f78c7:
cmp dword ptr [edx], edi
je short loc_5f78d6
inc eax
add edx, 014h
cmp eax, 8
jl short loc_5f78c7
jmp short loc_5f78e1
loc_5f78d6:
lea eax, [eax + eax*4]
mov edx, dword ptr [esp + eax*4 + 01Ch]
test edx, edx
jne short loc_5f78f4
loc_5f78e1:
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov dword ptr [esi - 4], 0
mov dword ptr [esi], 0
loc_5f78f4:
add esi, 014h
dec ebx
jne short loc_5f78b8
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ebp + 014Ch], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [ebp + 0150h], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [ebp + 0160h], edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [ebp + 0164h], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [ebp + 0174h], ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [ebp + 0178h], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ebp + 0188h], eax
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [ebp + 018Ch], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [ebp + 019Ch], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ebp + 01A0h], eax
mov eax, dword ptr [esp + 090h]
pop edi
mov dword ptr [ebp + 01B0h], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [ebp + 01B4h], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [ebp + 01C4h], eax
mov eax, dword ptr [esp + 0A4h]
pop esi
mov dword ptr [ebp + 01C8h], ecx
mov dword ptr [ebp + 01D8h], edx
mov dword ptr [ebp + 01DCh], eax
pop ebp
pop ebx
add esp, 0A8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
