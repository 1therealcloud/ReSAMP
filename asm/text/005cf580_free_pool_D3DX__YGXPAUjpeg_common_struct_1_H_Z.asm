.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_free_large@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z:near
extern ?jpeg_free_small@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z:near
public ?free_pool@D3DX@@YGXPAUjpeg_common_struct@1@H@Z
public loc_5cf598
public loc_5cf5ae
public loc_5cf5c0
public loc_5cf5d6
public loc_5cf5dd
public loc_5cf5f0
public loc_5cf606
public loc_5cf60d
public loc_5cf614
public loc_5cf624
public loc_5cf64d
public loc_5cf660
public loc_5cf685
.text segment byte public use32 'CODE'
?free_pool@D3DX@@YGXPAUjpeg_common_struct@1@H@Z:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 010h]
test ebp, ebp
push esi
mov esi, dword ptr [ebx + 4]
push edi
jl short loc_5cf598
cmp ebp, 2
jl short loc_5cf5ae
loc_5cf598:
mov eax, dword ptr [ebx]
mov dword ptr [eax + 014h], 0Eh
mov ecx, dword ptr [ebx]
mov dword ptr [ecx + 018h], ebp
mov edx, dword ptr [ebx]
push ebx
call dword ptr [edx]
add esp, 4
loc_5cf5ae:
cmp ebp, 1
jne short loc_5cf614
mov edi, dword ptr [esi + 044h]
test edi, edi
je short loc_5cf5dd
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5cf5c0:
mov al, byte ptr [edi + 022h]
test al, al
je short loc_5cf5d6
lea eax, [edi + 028h]
push eax
push ebx
mov byte ptr [edi + 022h], 0
call dword ptr [edi + 030h]
add esp, 8
loc_5cf5d6:
mov edi, dword ptr [edi + 024h]
test edi, edi
jne short loc_5cf5c0
loc_5cf5dd:
mov edi, dword ptr [esi + 048h]
test edi, edi
mov dword ptr [esi + 044h], 0
je short loc_5cf60d
jmp short loc_5cf5f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cf5f0:
mov al, byte ptr [edi + 022h]
test al, al
je short loc_5cf606
lea ecx, [edi + 028h]
push ecx
push ebx
mov byte ptr [edi + 022h], 0
call dword ptr [edi + 030h]
add esp, 8
loc_5cf606:
mov edi, dword ptr [edi + 024h]
test edi, edi
jne short loc_5cf5f0
loc_5cf60d:
mov dword ptr [esi + 048h], 0
loc_5cf614:
mov eax, dword ptr [esi + ebp*4 + 03Ch]
test eax, eax
mov dword ptr [esi + ebp*4 + 03Ch], 0
je short loc_5cf64d
loc_5cf624:
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 4]
mov edi, dword ptr [eax]
lea ebp, [edx + ecx*1 + 010h]
push ebp
push eax
push ebx
call near ptr ?jpeg_free_large@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z
mov edx, dword ptr [esi + 04Ch]
sub edx, ebp
add esp, 0Ch
test edi, edi
mov dword ptr [esi + 04Ch], edx
mov eax, edi
jne short loc_5cf624
mov ebp, dword ptr [esp + 018h]
loc_5cf64d:
mov eax, dword ptr [esi + ebp*4 + 034h]
test eax, eax
mov dword ptr [esi + ebp*4 + 034h], 0
je short loc_5cf685
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cf660:
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 4]
mov edi, dword ptr [eax]
lea ebp, [edx + ecx*1 + 010h]
push ebp
push eax
push ebx
call near ptr ?jpeg_free_small@D3DX@@YGXPAUjpeg_common_struct@1@PAXI@Z
mov edx, dword ptr [esi + 04Ch]
sub edx, ebp
add esp, 0Ch
test edi, edi
mov dword ptr [esi + 04Ch], edx
mov eax, edi
jne short loc_5cf660
loc_5cf685:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
