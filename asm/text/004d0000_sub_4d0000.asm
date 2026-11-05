.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4cfb10:near
public sub_4d0000
public loc_4d0052
public loc_4d0085
public loc_4d008e
public loc_4d00b7
.text segment byte public use32 'CODE'
sub_4d0000:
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
fst dword ptr [esp + 014h]
test al, 1
jne short loc_4d0052
fmul dword ptr [esp + 018h]
fst dword ptr [esp + 014h]
loc_4d0052:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4d00b7
mov ecx, dword ptr [ecx + 010h]
mov dl, byte ptr [ecx + 4]
shr dl, 1
test dl, 1
je short loc_4d00b7
movsx eax, word ptr [ecx + 6]
mov dl, byte ptr [ecx + 4]
shr dl, 1
dec eax
test dl, 1
je short loc_4d0085
mov edx, dword ptr [ecx + 8]
shl eax, 4
add eax, edx
jmp short loc_4d008e
loc_4d0085:
mov ecx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*2]
loc_4d008e:
add eax, 0Ah
push eax
push esi
call near ptr sub_4cfb10
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi]
add esp, 8
fstp dword ptr [esi]
fld dword ptr [esp + 014h]
fmul dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 014h]
fmul dword ptr [esi + 8]
fstp dword ptr [esi + 8]
loc_4d00b7:
pop esi
add esp, 0Ch
ret 8
db 090h,090h
.text ends
end
