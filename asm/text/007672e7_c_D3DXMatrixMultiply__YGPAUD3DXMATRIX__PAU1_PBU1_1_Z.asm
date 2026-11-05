.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixMultiply@@YGPAUD3DXMATRIX@@PAU1@PBU1@1@Z
public loc_767301
public loc_767304
public loc_767518
.text segment byte public use32 'CODE'
?c_D3DXMatrixMultiply@@YGPAUD3DXMATRIX@@PAU1@PBU1@1@Z:
push ebp
mov ebp, esp
sub esp, 040h
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 0Ch]
cmp eax, edx
mov ecx, dword ptr [ebp + 010h]
push esi
je short loc_767301
cmp eax, ecx
mov esi, eax
jne short loc_767304
loc_767301:
lea esi, [ebp - 040h]
loc_767304:
fld dword ptr [edx + 0Ch]
fmul dword ptr [ecx + 030h]
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [edx + 8]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fstp dword ptr [esi]
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 014h]
fld dword ptr [edx + 0Ch]
fmul dword ptr [ecx + 034h]
faddp st(1), st(0)
fld dword ptr [edx + 8]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fld dword ptr [edx + 0Ch]
fmul dword ptr [ecx + 038h]
fld dword ptr [ecx + 8]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [edx + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fld dword ptr [ecx + 018h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fstp dword ptr [esi + 8]
fld dword ptr [edx + 0Ch]
fmul dword ptr [ecx + 03Ch]
fld dword ptr [ecx + 02Ch]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fld dword ptr [ecx + 01Ch]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fstp dword ptr [esi + 0Ch]
fld dword ptr [edx + 01Ch]
fmul dword ptr [ecx + 030h]
fld dword ptr [edx + 010h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [edx + 014h]
faddp st(1), st(0)
fld dword ptr [edx + 018h]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fstp dword ptr [esi + 010h]
fld dword ptr [edx + 018h]
fmul dword ptr [ecx + 024h]
fld dword ptr [edx + 01Ch]
fmul dword ptr [ecx + 034h]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [edx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 010h]
faddp st(1), st(0)
fstp dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fmul dword ptr [edx + 014h]
fld dword ptr [edx + 01Ch]
fmul dword ptr [ecx + 038h]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 010h]
faddp st(1), st(0)
fld dword ptr [edx + 018h]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fstp dword ptr [esi + 018h]
fld dword ptr [ecx + 01Ch]
fmul dword ptr [edx + 014h]
fld dword ptr [edx + 01Ch]
fmul dword ptr [ecx + 03Ch]
faddp st(1), st(0)
fld dword ptr [edx + 018h]
fmul dword ptr [ecx + 02Ch]
faddp st(1), st(0)
fld dword ptr [edx + 010h]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 01Ch]
fld dword ptr [edx + 02Ch]
fmul dword ptr [ecx + 030h]
fld dword ptr [edx + 020h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [edx + 024h]
faddp st(1), st(0)
fld dword ptr [edx + 028h]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fstp dword ptr [esi + 020h]
fld dword ptr [edx + 02Ch]
fmul dword ptr [ecx + 034h]
fld dword ptr [edx + 028h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [edx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 020h]
faddp st(1), st(0)
fstp dword ptr [esi + 024h]
fld dword ptr [ecx + 018h]
fmul dword ptr [edx + 024h]
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 020h]
faddp st(1), st(0)
fld dword ptr [edx + 02Ch]
fmul dword ptr [ecx + 038h]
faddp st(1), st(0)
fld dword ptr [edx + 028h]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fstp dword ptr [esi + 028h]
fld dword ptr [edx + 02Ch]
fmul dword ptr [ecx + 03Ch]
fld dword ptr [edx + 028h]
fmul dword ptr [ecx + 02Ch]
faddp st(1), st(0)
fld dword ptr [ecx + 01Ch]
fmul dword ptr [edx + 024h]
faddp st(1), st(0)
fld dword ptr [edx + 020h]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 02Ch]
fld dword ptr [edx + 03Ch]
fmul dword ptr [ecx + 030h]
fld dword ptr [edx + 030h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [edx + 034h]
faddp st(1), st(0)
fld dword ptr [edx + 038h]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fstp dword ptr [esi + 030h]
fld dword ptr [edx + 03Ch]
fmul dword ptr [ecx + 034h]
fld dword ptr [edx + 038h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
cmp esi, eax
fmul dword ptr [edx + 034h]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 030h]
faddp st(1), st(0)
fstp dword ptr [esi + 034h]
fld dword ptr [ecx + 018h]
fmul dword ptr [edx + 034h]
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 030h]
faddp st(1), st(0)
fld dword ptr [edx + 03Ch]
fmul dword ptr [ecx + 038h]
faddp st(1), st(0)
fld dword ptr [edx + 038h]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fstp dword ptr [esi + 038h]
fld dword ptr [edx + 03Ch]
fmul dword ptr [ecx + 03Ch]
fld dword ptr [edx + 038h]
fmul dword ptr [ecx + 02Ch]
faddp st(1), st(0)
fld dword ptr [ecx + 01Ch]
fmul dword ptr [edx + 034h]
faddp st(1), st(0)
fld dword ptr [edx + 030h]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 03Ch]
je short loc_767518
push edi
push 010h
pop ecx
mov edi, eax
rep movsd
pop edi
loc_767518:
pop esi
leave
ret 0Ch
.text ends
end
