.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIgnoringExtraPng_rea:byte
extern sub_7d1310:near
extern sub_7d1320:near
extern sub_7d1360:near
extern sub_7d1380:near
extern sub_7d13b0:near
extern sub_7d1440:near
extern sub_7d1450:near
extern sub_7d1460:near
extern sub_7d3010:near
extern sub_7d3510:near
extern sub_7d3ab0:near
extern sub_7d3e90:near
extern sub_7d43e0:near
extern sub_7d4b80:near
extern sub_7d4ba0:near
extern sub_7d5480:near
extern sub_7d5790:near
extern sub_7d57a0:near
extern sub_7d5fe0:near
extern sub_7d6e70:near
extern sub_7debd0:near
extern sub_7e7530:near
public sub_7d4990
public loc_7d49aa
public loc_7d49c6
public loc_7d49d4
public loc_7d49e2
public loc_7d4a09
public loc_7d4a12
public loc_7d4a20
public loc_7d4a4f
public loc_7d4a5c
public loc_7d4a6a
public loc_7d4a78
public loc_7d4a89
public loc_7d4a97
public loc_7d4ae4
public loc_7d4b06
public loc_7d4b31
public loc_7d4b39
public loc_7d4b51
public loc_7d4b5c
.text segment byte public use32 'CODE'
sub_7d4990:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
test bh, 4
je short loc_7d49aa
push esi
call near ptr sub_7d1450
add esp, 4
loc_7d49aa:
mov ebp, dword ptr [esp + 018h]
push ebp
push esi
call near ptr sub_7d3ab0
add esp, 8
test bl, 1
je short loc_7d49c6
push esi
call near ptr sub_7d5790
add esp, 4
loc_7d49c6:
test bl, 2
je short loc_7d49d4
push esi
call near ptr sub_7d57a0
add esp, 4
loc_7d49d4:
test bl, 8
je short loc_7d49e2
push esi
call near ptr sub_7d1360
add esp, 4
loc_7d49e2:
test bl, 010h
je short loc_7d4a12
cmp byte ptr [esi + 0127h], 8
jb short loc_7d4a09
cmp byte ptr [esi + 0126h], 3
je short loc_7d4a09
push 010h
push ebp
push esi
call near ptr sub_7d4b80
add esp, 0Ch
test eax, eax
je short loc_7d4a12
loc_7d4a09:
push esi
call near ptr sub_7d5fe0
add esp, 4
loc_7d4a12:
test bl, 020h
je short loc_7d4a20
push esi
call near ptr sub_7d1460
add esp, 4
loc_7d4a20:
test bl, 040h
je short loc_7d4a4f
push 2
push ebp
push esi
call near ptr sub_7d4b80
add esp, 0Ch
test eax, eax
je short loc_7d4a4f
lea eax, [esp + 01Ch]
push eax
push ebp
push esi
call near ptr sub_7d5480
mov ecx, dword ptr [esp + 028h]
push ecx
push esi
call near ptr sub_7d1380
add esp, 014h
loc_7d4a4f:
test bl, bl
jns short loc_7d4a5c
push esi
call near ptr sub_7d1310
add esp, 4
loc_7d4a5c:
test bh, 1
je short loc_7d4a6a
push esi
call near ptr sub_7d1440
add esp, 4
loc_7d4a6a:
test bh, 2
je short loc_7d4a78
push esi
call near ptr sub_7d1320
add esp, 4
loc_7d4a78:
test byte ptr [esi + 06Ch], 040h
jne short loc_7d4a89
push esi
call near ptr sub_7e7530
add esp, 4
jmp short loc_7d4a97
loc_7d4a89:
push offset aIgnoringExtraPng_rea
push esi
call near ptr sub_7d3510
add esp, 8
loc_7d4a97:
push ebp
push esi
call near ptr sub_7d6e70
push 0
push 040h
push ebp
push esi
call near ptr sub_7d3010
mov eax, dword ptr [ebp + 0F8h]
add esp, 018h
test eax, eax
jne short loc_7d4b06
mov edx, dword ptr [ebp + 4]
shl edx, 2
push edx
push esi
call near ptr sub_7debd0
mov ecx, dword ptr [ebp + 0B8h]
mov dword ptr [ebp + 0F8h], eax
mov eax, dword ptr [ebp + 4]
add esp, 8
or ecx, 040h
xor edi, edi
test eax, eax
mov dword ptr [ebp + 0B8h], ecx
jle short loc_7d4b06
loc_7d4ae4:
push ebp
push esi
call near ptr sub_7d4ba0
push eax
push esi
call near ptr sub_7debd0
mov ecx, dword ptr [ebp + 0F8h]
add esp, 010h
mov dword ptr [ecx + edi*4], eax
mov eax, dword ptr [ebp + 4]
inc edi
cmp edi, eax
jl short loc_7d4ae4
loc_7d4b06:
mov edx, dword ptr [ebp + 0F8h]
push esi
mov dword ptr [esp + 018h], edx
call near ptr sub_7d13b0
mov ebx, dword ptr [esi + 0CCh]
add esp, 4
test eax, eax
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi + 0D0h], ebx
jle short loc_7d4b5c
mov dword ptr [esp + 01Ch], eax
loc_7d4b31:
mov edi, dword ptr [esp + 014h]
test ebx, ebx
jbe short loc_7d4b51
loc_7d4b39:
mov eax, dword ptr [edi]
push 0
push eax
push esi
call near ptr sub_7d3e90
add esp, 0Ch
add edi, 4
dec ebx
jne short loc_7d4b39
mov ebx, dword ptr [esp + 018h]
loc_7d4b51:
mov eax, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_7d4b31
loc_7d4b5c:
mov edi, dword ptr [ebp + 8]
push ebp
or edi, 08000h
push esi
mov dword ptr [ebp + 8], edi
call near ptr sub_7d43e0
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
