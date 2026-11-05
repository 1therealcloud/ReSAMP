.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _RpHAnimKeyFrameMulRecip
public loc_7c6628
public loc_7c662e
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameMulRecip:
mov ecx, dword ptr [esp + 8]
sub esp, 020h
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 014h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne short loc_7c6628
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [ecx + 014h]
fstp dword ptr [esp + 01Ch]
fchs
fld dword ptr [ecx + 8]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr [ecx + 010h]
jmp short loc_7c662e
loc_7c6628:
fstp st(0)
fld dword ptr [esp + 018h]
loc_7c662e:
mov eax, dword ptr [esp + 024h]
push esi
push edi
lea edx, [eax + 8]
mov esi, edx
mov edi, dword ptr [esi]
mov dword ptr [esp + 8], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [esp + 0Ch], edi
mov edi, dword ptr [esi + 8]
mov dword ptr [esp + 010h], edi
mov esi, dword ptr [esi + 0Ch]
mov dword ptr [esp + 014h], esi
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul st(0), st(3)
faddp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [eax + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fstp dword ptr [edx]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fstp dword ptr [eax + 0Ch]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fld dword ptr [esp + 014h]
fmul st(0), st(2)
pop edi
pop esi
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fstp dword ptr [eax + 010h]
fstp st(0)
fld dword ptr [eax + 018h]
fsub dword ptr [ecx + 018h]
fstp dword ptr [eax + 018h]
fld dword ptr [eax + 01Ch]
fsub dword ptr [ecx + 01Ch]
fstp dword ptr [eax + 01Ch]
fld dword ptr [eax + 020h]
fsub dword ptr [ecx + 020h]
fstp dword ptr [eax + 020h]
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
