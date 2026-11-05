.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_866d90:byte
extern unk_866d94:byte
extern unk_866d95:byte
extern unk_866d9c:byte
public _ZN7CMatrix20ConvertToEulerAnglesERfS0_S0_i
public loc_59a93d
public loc_59a965
public loc_59a9dc
public loc_59a9fc
public loc_59aa0e
public loc_59aa25
public loc_59aa38
.text segment byte public use32 'CODE'
_ZN7CMatrix20ConvertToEulerAnglesERfS0_S0_i:
sub esp, 028h
mov eax, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ecx + 020h]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [ecx + 028h]
push ebx
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esp + 03Ch]
push ebp
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [ecx + 024h]
mov ecx, eax
shr eax, 1
push esi
push edi
mov edi, eax
shr eax, 1
mov ebx, eax
shr eax, 1
and ecx, 1
and eax, 3
movzx esi, byte ptr [eax + unk_866d9c]
mov dword ptr [esp + 010h], ecx
and ebx, 1
mov ecx, esi
and edi, 1
sub ecx, ebx
cmp edi, 1
movzx ecx, byte ptr [ecx + unk_866d95]
mov dword ptr [esp + 030h], edx
movzx edx, byte ptr [esi + ebx*1 + unk_866d94]
jne near ptr loc_59a965
lea eax, [esi + esi*2]
lea edi, [eax + ecx*1]
fld dword ptr [esp + edi*4 + 014h]
lea ebp, [eax + edx*1]
fld dword ptr [esp + ebp*4 + 014h]
lea edi, [esp + edi*4 + 014h]
fld st(0)
lea ebp, [esp + ebp*4 + 014h]
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr ds:[unk_866d90]
fnstsw ax
test ah, 041h
jne short loc_59a93d
fld dword ptr [ebp]
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [edi]
mov edi, esi
fpatan
shl edi, 4
lea ebp, [esi + edx*2]
add edx, ebp
fstp dword ptr [eax]
fld dword ptr [esp + edi*1 + 014h]
mov edi, dword ptr [esp + 040h]
fpatan
fstp dword ptr [edi]
fld dword ptr [esp + edx*4 + 014h]
lea edx, [esi + ecx*2]
add ecx, edx
fld dword ptr [esp + ecx*4 + 014h]
fchs
mov ecx, dword ptr [esp + 044h]
fpatan
fstp dword ptr [ecx]
jmp near ptr loc_59aa0e
loc_59a93d:
lea eax, [ecx + edx*2]
mov ecx, edx
add ecx, eax
fld dword ptr [esp + ecx*4 + 014h]
shl edx, 4
fchs
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [esp + edx*1 + 014h]
fpatan
shl esi, 4
fstp dword ptr [eax]
fld dword ptr [esp + esi*1 + 014h]
jmp near ptr loc_59a9fc
loc_59a965:
lea edi, [edx + edx*2]
mov eax, esi
shl eax, 4
lea ebp, [edi + esi*1]
fld dword ptr [esp + ebp*4 + 014h]
lea eax, [esp + eax*1 + 014h]
fld dword ptr [eax]
lea ebp, [esp + ebp*4 + 014h]
fld st(1)
mov dword ptr [esp + 048h], eax
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcom dword ptr ds:[unk_866d90]
fnstsw ax
test ah, 041h
mov eax, dword ptr [esp + 03Ch]
jne short loc_59a9dc
lea edi, [ecx + ecx*2]
add edx, edi
fld dword ptr [esp + edx*4 + 014h]
shl ecx, 4
fld dword ptr [esp + ecx*1 + 014h]
fpatan
add edi, esi
mov ecx, dword ptr [esp + 048h]
fstp dword ptr [eax]
fld dword ptr [esp + edi*4 + 014h]
mov edi, dword ptr [esp + 040h]
fchs
fxch st(1)
fpatan
fstp dword ptr [edi]
fld dword ptr [ebp]
fld dword ptr [ecx]
mov ecx, dword ptr [esp + 044h]
fpatan
fstp dword ptr [ecx]
jmp short loc_59aa0e
loc_59a9dc:
add edi, ecx
fld dword ptr [esp + edi*4 + 014h]
shl edx, 4
fchs
fld dword ptr [esp + edx*1 + 014h]
fpatan
lea edx, [esi + ecx*2]
add ecx, edx
fstp dword ptr [eax]
fld dword ptr [esp + ecx*4 + 014h]
fchs
fxch st(1)
loc_59a9fc:
fpatan
mov edi, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 044h]
fstp dword ptr [edi]
mov dword ptr [ecx], 0
loc_59aa0e:
cmp ebx, 1
jne short loc_59aa25
fld dword ptr [eax]
fchs
fstp dword ptr [eax]
fld dword ptr [edi]
fchs
fstp dword ptr [edi]
fld dword ptr [ecx]
fchs
fstp dword ptr [ecx]
loc_59aa25:
cmp dword ptr [esp + 010h], 1
pop edi
pop esi
pop ebp
pop ebx
jne short loc_59aa38
mov edx, dword ptr [ecx]
fld dword ptr [eax]
mov dword ptr [eax], edx
fstp dword ptr [ecx]
loc_59aa38:
add esp, 028h
ret 010h
db 090h,090h
.text ends
end
