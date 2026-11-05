.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_866d94:byte
extern unk_866d95:byte
extern unk_866d9c:byte
public _ZN7CMatrix22ConvertFromEulerAnglesEfffi
public loc_59aa94
public loc_59aa98
public loc_59aab1
public loc_59aab5
public loc_59abb2
public loc_59ac40
.text segment byte public use32 'CODE'
_ZN7CMatrix22ConvertFromEulerAnglesEfffi:
mov eax, dword ptr [esp + 010h]
sub esp, 038h
push ebx
mov ebx, eax
shr eax, 1
push ebp
mov ebp, eax
shr eax, 1
push esi
push edi
mov edi, eax
shr eax, 1
and eax, 3
movzx edx, byte ptr [eax + unk_866d9c]
and edi, 1
movzx esi, byte ptr [edx + edi*1 + unk_866d94]
mov eax, edx
and ebx, 1
sub eax, edi
movzx eax, byte ptr [eax + unk_866d95]
and ebp, 1
cmp ebx, 1
jne short loc_59aa94
mov ebx, dword ptr [esp + 04Ch]
fld dword ptr [esp + 054h]
mov dword ptr [esp + 04Ch], ebx
mov dword ptr [esp + 054h], ebx
jmp short loc_59aa98
loc_59aa94:
fld dword ptr [esp + 04Ch]
loc_59aa98:
cmp edi, 1
jne short loc_59aab1
fchs
fld dword ptr [esp + 050h]
fchs
fld dword ptr [esp + 054h]
fchs
fstp dword ptr [esp + 054h]
jmp short loc_59aab5
loc_59aab1:
fld dword ptr [esp + 050h]
loc_59aab5:
fld st(1)
mov edi, edx
fcos
shl edi, 4
cmp ebp, 1
fstp dword ptr [esp + 020h]
fld st(0)
fcos
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 054h]
fcos
fstp dword ptr [esp + 058h]
fxch st(1)
fsin
fstp dword ptr [esp + 01Ch]
fsin
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 054h]
fsin
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 058h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
jne near ptr loc_59abb2
fld dword ptr [esp + 050h]
fstp dword ptr [esp + edi*1 + 024h]
lea edi, [edx + edx*2]
fld dword ptr [esp + 04Ch]
lea ebx, [edi + esi*1]
fmul dword ptr [esp + 01Ch]
add edi, eax
fstp dword ptr [esp + ebx*4 + 024h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + edi*4 + 024h]
lea edi, [esi + esi*2]
lea ebx, [edi + edx*1]
fmul dword ptr [esp + 04Ch]
add edi, eax
fstp dword ptr [esp + ebx*4 + 024h]
mov ebx, esi
fld dword ptr [esp + 054h]
shl ebx, 4
fmul dword ptr [esp + 050h]
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + ebx*1 + 024h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 050h]
fchs
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + edi*4 + 024h]
lea edi, [eax + eax*2]
fld dword ptr [esp + 04Ch]
add edx, edi
fmul dword ptr [esp + 058h]
add edi, esi
fchs
fstp dword ptr [esp + edx*4 + 024h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 050h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + edi*4 + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 050h]
fsub dword ptr [esp + 054h]
jmp near ptr loc_59ac40
loc_59abb2:
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + edi*1 + 024h]
lea edi, [edx + edx*2]
fld dword ptr [esp + 018h]
lea ebx, [edi + esi*1]
fmul dword ptr [esp + 04Ch]
add edi, eax
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + ebx*4 + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 04Ch]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + edi*4 + 024h]
lea edi, [esi + esi*2]
lea ebx, [edi + edx*1]
fmul dword ptr [esp + 050h]
add edi, eax
fstp dword ptr [esp + ebx*4 + 024h]
mov ebx, esi
fld dword ptr [esp + 054h]
shl ebx, 4
fmul dword ptr [esp + 04Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + ebx*1 + 024h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 04Ch]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + edi*4 + 024h]
lea edi, [eax + eax*2]
fld dword ptr [esp + 04Ch]
add edx, edi
fchs
add edi, esi
fstp dword ptr [esp + edx*4 + 024h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + edi*4 + 024h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 020h]
loc_59ac40:
shl eax, 4
fstp dword ptr [esp + eax*1 + 024h]
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 034h]
pop edi
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 014h], eax
mov eax, dword ptr [esp + 038h]
pop esi
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 020h], eax
mov eax, dword ptr [esp + 03Ch]
pop ebp
mov dword ptr [ecx + 024h], edx
mov dword ptr [ecx + 028h], eax
pop ebx
add esp, 038h
ret 010h
db 090h
.text ends
end
