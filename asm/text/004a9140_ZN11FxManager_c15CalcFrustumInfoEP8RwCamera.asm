.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a310:byte
extern unk_85a7bc:byte
extern unk_85a994:byte
extern unk_85a998:byte
public _ZN11FxManager_c15CalcFrustumInfoEP8RwCamera
.text segment byte public use32 'CODE'
_ZN11FxManager_c15CalcFrustumInfoEP8RwCamera:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax + 06Ch]
mov edx, dword ptr [eax + 4]
fld dword ptr [eax + 068h]
add edx, 010h
fld st(0)
push esi
fmul st(0), st(1)
push edi
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld st(0)
fld qword ptr ds:[unk_85a310]
fpatan
fmul dword ptr ds:[unk_85a998]
fstp dword ptr [esp + 018h]
fld st(0)
fmulp st(1), st(0)
fadd dword ptr ds:[fOne]
fsqrt
fmul dword ptr [eax + 084h]
fld dword ptr [esp + 018h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[unk_85a994]
fmul dword ptr ds:[unk_85a7bc]
fsin
fxch st(1)
fxch st(1)
fdivp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_85a7bc]
fsin
fst dword ptr [esp + 018h]
fmulp st(1), st(0)
fld dword ptr [edx + 020h]
fmul st(0), st(1)
fld dword ptr [edx + 024h]
fmul st(0), st(2)
fld dword ptr [edx + 028h]
fmul st(0), st(3)
fstp dword ptr [esp + 010h]
fld dword ptr [edx + 030h]
fadd st(0), st(2)
fstp dword ptr [esp + 8]
fld dword ptr [edx + 034h]
fadd st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
fld dword ptr [edx + 038h]
fadd dword ptr [esp + 010h]
mov esi, dword ptr [esp + 8]
lea edx, [ecx + 034h]
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], esi
fstp dword ptr [esp + 010h]
mov esi, dword ptr [esp + 010h]
mov dword ptr [edx + 8], esi
fstp dword ptr [ecx + 040h]
lea edx, [eax + 0BCh]
mov edi, dword ptr [edx]
lea esi, [ecx + 048h]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
mov edx, dword ptr [eax + 0C8h]
mov dword ptr [ecx + 054h], edx
lea edx, [eax + 0D0h]
mov edi, dword ptr [edx]
lea esi, [ecx + 058h]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
mov edx, dword ptr [eax + 0DCh]
mov dword ptr [ecx + 064h], edx
lea edx, [eax + 0E4h]
mov edi, dword ptr [edx]
lea esi, [ecx + 068h]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
mov edx, dword ptr [eax + 0F0h]
mov dword ptr [ecx + 074h], edx
lea edx, [eax + 0F8h]
mov edi, dword ptr [edx]
lea esi, [ecx + 078h]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
mov eax, dword ptr [eax + 0104h]
pop edi
mov dword ptr [ecx + 084h], eax
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
