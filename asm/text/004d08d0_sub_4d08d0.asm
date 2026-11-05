.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CQuaternion5SlerpERKS_S1_fff:near
extern _unpackAnimationFrameRotation:near
extern fZero:byte
extern sub_4cfb10:near
extern sub_4d0570:near
extern unk_859044:byte
public sub_4d08d0
public loc_4d094b
public loc_4d0968
public loc_4d0994
public loc_4d099d
public loc_4d09bb
public loc_4d09c4
public loc_4d09ed
public loc_4d09f5
public loc_4d0aa8
public loc_4d0b55
.text segment byte public use32 'CODE'
sub_4d08d0:
sub esp, 034h
push ebx
mov ebx, dword ptr [esp + 03Ch]
push ebp
push esi
mov esi, dword ptr [esp + 048h]
push edi
mov edi, ecx
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov eax, ebx
mov dword ptr [eax], ecx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
xor eax, eax
mov dword ptr [esi], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [edi + 014h]
test byte ptr [eax + 02Eh], 1
mov byte ptr [esp + 013h], 0
je short loc_4d094b
fld dword ptr [eax + 028h]
fsubr dword ptr [edi + 0Ch]
fst dword ptr [edi + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4d094b
mov ecx, edi
call near ptr sub_4d0570
mov byte ptr [esp + 013h], al
loc_4d094b:
mov eax, dword ptr [edi + 014h]
mov dl, byte ptr [eax + 02Eh]
fld dword ptr [eax + 018h]
shr dl, 4
fst dword ptr [esp + 048h]
test dl, 1
jne short loc_4d0968
fmul dword ptr [esp + 050h]
fst dword ptr [esp + 048h]
loc_4d0968:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4d0b55
mov ecx, dword ptr [edi + 010h]
mov dl, byte ptr [ecx + 4]
movsx eax, word ptr [edi + 0Ah]
shr dl, 1
test dl, 1
je short loc_4d0994
mov edx, dword ptr [ecx + 8]
shl eax, 4
add eax, edx
jmp short loc_4d099d
loc_4d0994:
mov edx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea eax, [edx + eax*2]
loc_4d099d:
mov dl, byte ptr [ecx + 4]
shr dl, 1
test dl, 1
mov dword ptr [esp + 050h], eax
movsx eax, word ptr [edi + 8]
je short loc_4d09bb
mov edx, dword ptr [ecx + 8]
shl eax, 4
add eax, edx
mov ebp, eax
jmp short loc_4d09c4
loc_4d09bb:
mov edx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea ebp, [edx + eax*2]
loc_4d09c4:
mov ax, word ptr [ebp + 8]
test ax, ax
je short loc_4d09ed
movsx eax, ax
mov dword ptr [esp + 04Ch], eax
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_859044]
fld st(0)
fsub dword ptr [edi + 0Ch]
fdiv st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
jmp short loc_4d09f5
loc_4d09ed:
mov dword ptr [esp + 04Ch], 0
loc_4d09f5:
mov cl, byte ptr [ecx + 4]
shr cl, 1
test cl, 1
je near ptr loc_4d0aa8
mov edx, dword ptr [esp + 050h]
add edx, 0Ah
push edx
lea eax, [esp + 018h]
push eax
call near ptr sub_4cfb10
lea ecx, [ebp + 0Ah]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr sub_4cfb10
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 024h]
mov eax, ebx
fld dword ptr [esp + 038h]
add esp, 010h
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 034h]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fxch st(1)
mov dword ptr [eax], ecx
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 048h]
mov dword ptr [eax + 8], ecx
fmul dword ptr [ebx]
fstp dword ptr [ebx]
fld dword ptr [esp + 048h]
fmul dword ptr [ebx + 4]
fstp dword ptr [ebx + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
loc_4d0aa8:
mov edx, dword ptr [edi + 010h]
test byte ptr [edx + 4], 1
je near ptr loc_4d0b55
mov eax, dword ptr [esp + 050h]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _unpackAnimationFrameRotation
lea edx, [esp + 03Ch]
push ebp
push edx
call near ptr _unpackAnimationFrameRotation
mov eax, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 038h]
add esp, 010h
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esp + 04Ch]
push edx
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [edi + 4]
push eax
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [edi]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 044h]
push eax
mov ecx, esi
call near ptr _ZN11CQuaternion5SlerpERKS_S1_fff
fld dword ptr [esp + 048h]
fmul dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esp + 048h]
fmul dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [esi + 8]
fstp dword ptr [esi + 8]
fld dword ptr [esp + 048h]
fmul dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
loc_4d0b55:
mov al, byte ptr [esp + 013h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
