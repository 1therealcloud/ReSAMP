.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4cfb10:near
extern unk_859044:byte
public sub_4cfe60
public loc_4cfeb6
public loc_4cfee6
public loc_4cfeef
public loc_4cff09
public loc_4cff12
public loc_4cff49
public loc_4cff51
public loc_4cfff2
public loc_4cfff4
.text segment byte public use32 'CODE'
sub_4cfe60:
sub esp, 028h
push esi
push edi
mov edi, dword ptr [esp + 034h]
mov esi, ecx
mov dword ptr [esp + 0Ch], 0
mov ecx, dword ptr [esp + 0Ch]
mov eax, edi
mov dword ptr [eax], ecx
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 014h]
mov dl, byte ptr [eax + 02Eh]
fld dword ptr [eax + 018h]
shr dl, 4
fst dword ptr [esp + 8]
test dl, 1
jne short loc_4cfeb6
fmul dword ptr [esp + 038h]
fst dword ptr [esp + 8]
loc_4cfeb6:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4cfff4
mov eax, dword ptr [esi + 010h]
mov cl, byte ptr [eax + 4]
movsx edx, word ptr [esi + 0Ah]
shr cl, 1
test cl, 1
push ebx
push ebp
je short loc_4cfee6
mov ecx, dword ptr [eax + 8]
shl edx, 4
add edx, ecx
mov ebp, edx
jmp short loc_4cfeef
loc_4cfee6:
mov ecx, dword ptr [eax + 8]
lea edx, [edx + edx*4]
lea ebp, [ecx + edx*2]
loc_4cfeef:
mov cl, byte ptr [eax + 4]
movsx edx, word ptr [esi + 8]
shr cl, 1
test cl, 1
je short loc_4cff09
mov ecx, dword ptr [eax + 8]
shl edx, 4
add edx, ecx
mov ebx, edx
jmp short loc_4cff12
loc_4cff09:
mov ecx, dword ptr [eax + 8]
lea edx, [edx + edx*4]
lea ebx, [ecx + edx*2]
loc_4cff12:
mov dl, byte ptr [eax + 4]
shr dl, 1
test dl, 1
je near ptr loc_4cfff2
mov ax, word ptr [ebx + 8]
test ax, ax
je short loc_4cff49
movsx eax, ax
mov dword ptr [esp + 03Ch], eax
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_859044]
fld st(0)
fsub dword ptr [esi + 0Ch]
fdiv st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
jmp short loc_4cff51
loc_4cff49:
mov dword ptr [esp + 03Ch], 0
loc_4cff51:
add ebp, 0Ah
lea ecx, [esp + 014h]
push ebp
push ecx
call near ptr sub_4cfb10
add ebx, 0Ah
lea edx, [esp + 028h]
push ebx
push edx
call near ptr sub_4cfb10
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
mov eax, edi
fld dword ptr [esp + 034h]
add esp, 010h
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fxch st(1)
mov dword ptr [eax], ecx
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fadd dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
fmul dword ptr [edi]
fstp dword ptr [edi]
fld dword ptr [esp + 010h]
fmul dword ptr [edi + 4]
fstp dword ptr [edi + 4]
fld dword ptr [esp + 010h]
fmul dword ptr [edi + 8]
fstp dword ptr [edi + 8]
loc_4cfff2:
pop ebp
pop ebx
loc_4cfff4:
pop edi
pop esi
add esp, 028h
ret 8
db 090h,090h,090h,090h
.text ends
end
