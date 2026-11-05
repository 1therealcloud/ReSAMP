.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?examine_app0@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z:near
extern ?examine_app14@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z:near
public ?get_interesting_appn@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cbf2c
public loc_5cbf31
public loc_5cbf4d
public loc_5cbf57
public loc_5cbf5c
public loc_5cbf76
public loc_5cbf84
public loc_5cbf90
public loc_5cbfb0
public loc_5cbfc1
public loc_5cbffc
public loc_5cc00f
public loc_5cc020
public loc_5cc024
public loc_5cc03c
.text segment byte public use32 'CODE'
?get_interesting_appn@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
sub esp, 01Ch
mov eax, dword ptr [esp + 020h]
push ebx
push ebp
push edi
mov edi, dword ptr [eax + 018h]
mov ebp, dword ptr [edi + 4]
test ebp, ebp
mov ebx, dword ptr [edi]
mov dword ptr [esp + 014h], edi
jne short loc_5cbf31
push eax
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
jne short loc_5cbf2c
pop edi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_5cbf2c:
mov ebx, dword ptr [edi]
mov ebp, dword ptr [edi + 4]
loc_5cbf31:
xor eax, eax
mov ah, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
push esi
mov esi, eax
jne short loc_5cbf5c
mov ecx, dword ptr [esp + 030h]
push ecx
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
jne short loc_5cbf57
loc_5cbf4d:
pop esi
pop edi
pop ebp
xor al, al
pop ebx
add esp, 01Ch
ret
loc_5cbf57:
mov ebx, dword ptr [edi]
mov ebp, dword ptr [edi + 4]
loc_5cbf5c:
movzx edx, byte ptr [ebx]
add esi, edx
dec ebp
sub esi, 2
inc ebx
cmp esi, 0Eh
jl short loc_5cbf76
mov eax, 0Eh
mov dword ptr [esp + 010h], eax
jmp short loc_5cbf84
loc_5cbf76:
xor eax, eax
test esi, esi
setle al
dec eax
and eax, esi
mov dword ptr [esp + 010h], eax
loc_5cbf84:
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 014h], ecx
jbe short loc_5cbfc1
mov edi, edi
loc_5cbf90:
test ebp, ebp
jne short loc_5cbfb0
mov ecx, dword ptr [esp + 030h]
push ecx
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je short loc_5cbf4d
mov ebx, dword ptr [edi]
mov ebp, dword ptr [edi + 4]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
loc_5cbfb0:
mov dl, byte ptr [ebx]
dec ebp
inc ebx
mov byte ptr [esp + ecx*1 + 01Ch], dl
inc ecx
cmp ecx, eax
mov dword ptr [esp + 014h], ecx
jb short loc_5cbf90
loc_5cbfc1:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [edx + 017Ch]
sub esi, eax
sub ecx, 0E0h
mov dword ptr [esp + 014h], esi
je short loc_5cc00f
sub ecx, 0Eh
je short loc_5cbffc
mov eax, dword ptr [edx]
mov dword ptr [eax + 014h], 044h
mov ecx, dword ptr [edx]
mov eax, dword ptr [edx + 017Ch]
mov dword ptr [ecx + 018h], eax
mov ecx, dword ptr [edx]
push edx
call dword ptr [ecx]
add esp, 4
jmp short loc_5cc024
loc_5cbffc:
push esi
mov ecx, eax
lea eax, [esp + 020h]
mov esi, edx
call near ptr ?examine_app14@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z
add esp, 4
jmp short loc_5cc020
loc_5cc00f:
mov ecx, esi
lea edi, [esp + 01Ch]
mov esi, edx
call near ptr ?examine_app0@D3DX@@YGXPAUjpeg_decompress_struct@1@PAEIJ@Z
mov edi, dword ptr [esp + 018h]
loc_5cc020:
mov esi, dword ptr [esp + 014h]
loc_5cc024:
test esi, esi
mov dword ptr [edi], ebx
mov dword ptr [edi + 4], ebp
jle short loc_5cc03c
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [eax + 018h]
push esi
push eax
call dword ptr [edx + 010h]
add esp, 8
loc_5cc03c:
pop esi
pop edi
pop ebp
mov al, 1
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
