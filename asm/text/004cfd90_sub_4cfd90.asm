.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_4cfd90
public loc_4cfdda
public loc_4cfe03
public loc_4cfe0c
public loc_4cfe4a
.text segment byte public use32 'CODE'
sub_4cfd90:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [esp + 4], 0
mov edx, dword ptr [esp + 4]
mov eax, esi
mov dword ptr [eax], edx
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 018h]
mov al, byte ptr [eax + 02Eh]
shr al, 4
test al, 1
jne short loc_4cfdda
fmul dword ptr [esp + 018h]
loc_4cfdda:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4cfe4a
mov ecx, dword ptr [ecx + 010h]
movsx eax, word ptr [ecx + 6]
mov dl, byte ptr [ecx + 4]
shr dl, 1
dec eax
test dl, 1
je short loc_4cfe03
mov edx, dword ptr [ecx + 8]
shl eax, 5
add eax, edx
jmp short loc_4cfe0c
loc_4cfe03:
mov edx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea eax, [edx + eax*4]
loc_4cfe0c:
mov cl, byte ptr [ecx + 4]
shr cl, 1
test cl, 1
je short loc_4cfe4a
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
fld st(0)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 8]
fmul dword ptr [eax + 01Ch]
mov eax, dword ptr [esp + 8]
mov dword ptr [esi], edx
mov dword ptr [esi + 4], eax
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], ecx
pop esi
add esp, 0Ch
ret 8
loc_4cfe4a:
fstp st(0)
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
