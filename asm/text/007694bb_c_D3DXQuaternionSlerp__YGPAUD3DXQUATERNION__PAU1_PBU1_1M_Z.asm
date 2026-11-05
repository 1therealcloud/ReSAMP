.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_877720:byte
public ?c_D3DXQuaternionSlerp@@YGPAUD3DXQUATERNION@@PAU1@PBU1@1M@Z
public loc_7694fa
public loc_769501
public loc_769556
public loc_76955b
.text segment byte public use32 'CODE'
?c_D3DXQuaternionSlerp@@YGPAUD3DXQUATERNION@@PAU1@PBU1@1M@Z:
push ebp
mov ebp, esp
push ecx
mov ecx, dword ptr [ebp + 0Ch]
fld1
fsub dword ptr [ebp + 014h]
mov edx, dword ptr [ebp + 010h]
fld dword ptr [ecx]
fmul dword ptr [edx]
fld dword ptr [edx + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [edx + 0Ch]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_7694fa
fld1
fstp dword ptr [ebp + 0Ch]
jmp short loc_769501
loc_7694fa:
mov dword ptr [ebp + 0Ch], 0BF800000h
loc_769501:
fld dword ptr [ebp + 0Ch]
fmul st(0), st(1)
fst dword ptr [ebp + 010h]
fstp st(1)
fld1
fsub st(0), st(1)
fcomp dword ptr ds:[unk_877720]
fnstsw ax
test ah, 041h
jne short loc_769556
fld st(0)
fmul st(0), st(1)
fsubr dword ptr ds:[fOne]
fsqrt
fstp st(1)
fld st(0)
fld dword ptr [ebp + 010h]
fpatan
fstp dword ptr [ebp + 010h]
fld1
fdiv st(0), st(1)
fstp dword ptr [ebp - 4]
fstp st(0)
fld dword ptr [ebp + 010h]
fmul st(0), st(1)
fsin
fstp st(1)
fmul dword ptr [ebp - 4]
fld dword ptr [ebp + 010h]
fmul dword ptr [ebp + 014h]
fsin
fmul dword ptr [ebp - 4]
jmp short loc_76955b
loc_769556:
fstp st(0)
fld dword ptr [ebp + 014h]
loc_76955b:
fmul dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 8]
fld st(1)
fmul dword ptr [ecx]
fld st(1)
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [edx + 4]
fld st(2)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fld st(0)
fmul dword ptr [edx + 8]
fld st(2)
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
fmul dword ptr [edx + 0Ch]
fld st(1)
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [eax + 0Ch]
fstp st(0)
leave
ret 010h
.text ends
end
