.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CQuaternion5SlerpERKS_S1_fff:near
extern fZero:byte
extern sub_4d04a0:near
public sub_4d06c0
public loc_4d0714
public loc_4d0735
public loc_4d0765
public loc_4d076e
public loc_4d0785
public loc_4d078e
public loc_4d07ad
public loc_4d07b5
public loc_4d0839
public loc_4d08bc
.text segment byte public use32 'CODE'
sub_4d06c0:
sub esp, 024h
xor eax, eax
push ebp
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [ebp], eax
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 8], eax
push esi
mov esi, dword ptr [esp + 034h]
push edi
mov edi, ecx
mov dword ptr [esi], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [edi + 014h]
test byte ptr [eax + 02Eh], 1
je short loc_4d0714
fld dword ptr [eax + 028h]
fsubr dword ptr [edi + 0Ch]
fst dword ptr [edi + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4d0714
mov ecx, edi
call near ptr sub_4d04a0
mov byte ptr [esp + 0Fh], al
loc_4d0714:
mov eax, dword ptr [edi + 014h]
mov dl, byte ptr [eax + 02Eh]
mov ecx, dword ptr [eax + 018h]
shr dl, 4
test dl, 1
mov dword ptr [esp + 034h], ecx
jne short loc_4d0735
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 034h]
loc_4d0735:
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4d08bc
movsx edx, word ptr [edi + 0Ah]
push ebx
mov ebx, dword ptr [edi + 010h]
mov al, byte ptr [ebx + 4]
shr al, 1
test al, 1
je short loc_4d0765
mov eax, dword ptr [ebx + 8]
shl edx, 5
add edx, eax
jmp short loc_4d076e
loc_4d0765:
lea ecx, [edx + edx*4]
mov edx, dword ptr [ebx + 8]
lea edx, [edx + ecx*4]
loc_4d076e:
mov al, byte ptr [ebx + 4]
movsx ecx, word ptr [edi + 8]
shr al, 1
test al, 1
je short loc_4d0785
mov eax, dword ptr [ebx + 8]
shl ecx, 5
add ecx, eax
jmp short loc_4d078e
loc_4d0785:
mov eax, dword ptr [ebx + 8]
lea ecx, [ecx + ecx*4]
lea ecx, [eax + ecx*4]
loc_4d078e:
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4d07ad
fld dword ptr [ecx + 010h]
fsub dword ptr [edi + 0Ch]
fdiv dword ptr [ecx + 010h]
fstp dword ptr [esp + 03Ch]
jmp short loc_4d07b5
loc_4d07ad:
mov dword ptr [esp + 03Ch], 0
loc_4d07b5:
mov al, byte ptr [ebx + 4]
shr al, 1
test al, 1
je short loc_4d0839
fld dword ptr [ecx + 014h]
mov eax, ebp
fsub dword ptr [edx + 014h]
fld dword ptr [ecx + 018h]
fsub dword ptr [edx + 018h]
fld dword ptr [ecx + 01Ch]
fsub dword ptr [edx + 01Ch]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 024h]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 024h]
fadd dword ptr [edx + 014h]
fstp dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 014h]
fxch st(1)
fadd dword ptr [edx + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [edx + 01Ch]
mov dword ptr [eax], ebx
mov ebx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], ebx
fstp dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 038h]
mov dword ptr [eax + 8], ebx
fmul dword ptr [ebp]
fstp dword ptr [ebp]
fld dword ptr [esp + 038h]
fmul dword ptr [ebp + 4]
fstp dword ptr [ebp + 4]
fld dword ptr [esp + 038h]
fmul dword ptr [ebp + 8]
fstp dword ptr [ebp + 8]
loc_4d0839:
mov eax, dword ptr [edi + 010h]
test byte ptr [eax + 4], 1
pop ebx
je short loc_4d08bc
fld dword ptr [ecx + 4]
mov eax, dword ptr [ecx]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx + 8]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [edi + 4]
fstp dword ptr [esp + 028h]
fld dword ptr [ecx + 0Ch]
mov ecx, dword ptr [edx]
fstp dword ptr [esp + 02Ch]
fld dword ptr [edx + 4]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edi]
fstp dword ptr [esp + 014h]
fld dword ptr [edx + 8]
fstp dword ptr [esp + 018h]
fld dword ptr [edx + 0Ch]
mov edx, dword ptr [esp + 038h]
push edx
push eax
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 020h]
fstp dword ptr [esp + 02Ch]
push eax
mov ecx, esi
call near ptr _ZN11CQuaternion5SlerpERKS_S1_fff
fld dword ptr [esp + 034h]
fmul dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esp + 034h]
fmul dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 034h]
fmul dword ptr [esi + 8]
fstp dword ptr [esi + 8]
fld dword ptr [esp + 034h]
fmul dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
loc_4d08bc:
mov al, byte ptr [esp + 0Fh]
pop edi
pop esi
pop ebp
add esp, 024h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
