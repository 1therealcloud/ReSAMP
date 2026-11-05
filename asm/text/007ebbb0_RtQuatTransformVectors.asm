.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtQuatTransformVectors
public loc_7ebc40
public loc_7ebd04
.text segment byte public use32 'CODE'
_RtQuatTransformVectors:
sub esp, 024h
push ebx
push esi
mov esi, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 030h]
fld dword ptr [esi + 0Ch]
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld dword ptr [esi + 8]
fld st(3)
fmul st(0), st(4)
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
test ebx, ebx
mov edx, eax
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esi]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [esi + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 0Ch]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 0Ch]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 0Ch]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
jle near ptr loc_7ebd04
push ebp
mov ebp, dword ptr [esp + 038h]
push edi
mov edi, eax
lea ecx, [ebp + 8]
sub edi, ebp
loc_7ebc40:
fld dword ptr [ecx - 4]
fmul dword ptr [esp + 014h]
mov eax, edx
fld dword ptr [esp + 010h]
fmul dword ptr [ecx - 8]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [esp + 020h]
fld dword ptr [ecx - 4]
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx - 8]
mov ebp, dword ptr [esp + 028h]
fld dword ptr [ecx]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [ecx - 4]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [ecx - 8]
mov dword ptr [eax], ebp
mov ebp, dword ptr [esp + 02Ch]
fsubp st(1), st(0)
mov dword ptr [eax + 4], ebp
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fld st(0)
mov dword ptr [eax + 8], ebp
fmul dword ptr [esi]
fadd dword ptr [edx]
fstp dword ptr [edx]
fld dword ptr [esi + 4]
fmul st(0), st(1)
fadd dword ptr [edx + 4]
fstp dword ptr [edx + 4]
fld dword ptr [esi + 8]
fmul st(0), st(1)
fadd dword ptr [edi + ecx*1]
fstp dword ptr [edi + ecx*1]
fstp st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [ecx - 8]
add edx, 0Ch
add ecx, 0Ch
dec ebx
fadd dword ptr [edx - 0Ch]
fstp dword ptr [edx - 0Ch]
fld dword ptr [ecx - 010h]
fmul dword ptr [esp + 044h]
fadd dword ptr [edx - 8]
fstp dword ptr [edx - 8]
fld dword ptr [ecx - 0Ch]
fmul dword ptr [esp + 044h]
fadd dword ptr [edi + ecx*1 - 0Ch]
fstp dword ptr [edi + ecx*1 - 0Ch]
jne near ptr loc_7ebc40
mov eax, dword ptr [esp + 038h]
pop edi
pop ebp
loc_7ebd04:
pop esi
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
