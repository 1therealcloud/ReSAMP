.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CWeather8WetRoadsE:byte
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern __ftol2:near
extern _floor:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern unk_858a10:byte
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_870fd0:byte
extern unk_871030:byte
extern unk_8710b0:byte
extern unk_8710b4:byte
extern unk_8710b8:byte
extern unk_8710bc:byte
extern unk_8710c0:byte
extern unk_8710c4:byte
extern unk_8710c8:byte
public _ZN11CAutomobile26DoBurstAndSoftGroundRatiosEv
public loc_6a4840
public loc_6a485f
public loc_6a48e7
public loc_6a493c
public loc_6a494b
public loc_6a4986
public loc_6a49bb
public loc_6a49e2
public loc_6a49eb
public loc_6a49f2
public loc_6a4a1b
public loc_6a4a83
public loc_6a4a9f
public loc_6a4aa1
public loc_6a4ac8
public loc_6a4acd
public loc_6a4acf
.text segment byte public use32 'CODE'
_ZN11CAutomobile26DoBurstAndSoftGroundRatiosEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 010h
push ebx
push ebp
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi + 014h]
add eax, 010h
push edi
mov dword ptr [esp + 018h], ecx
fmul dword ptr [eax + 8]
xor ebx, ebx
fld dword ptr [esi + 048h]
lea edi, [esi + 0848h]
fmul dword ptr [eax + 4]
lea ebp, [esi + 0747h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
fabs
fstp dword ptr [esp + 014h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a4840:
push ebx
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
cmp eax, 2
jne short loc_6a485f
mov edx, dword ptr ds:[unk_870fd0]
mov dword ptr [edi - 074h], edx
jmp near ptr loc_6a4acf
loc_6a485f:
push ebx
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
cmp eax, 1
jne short loc_6a48e7
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b14]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858a10]
call near ptr __ftol2
movzx eax, ax
add eax, 062h
mov dword ptr [esp + 01Ch], eax
fimul dword ptr [esp + 01Ch]
call near ptr __ftol2
cmp eax, 064h
jge near ptr loc_6a4acf
fld dword ptr [edi + 040h]
fsub dword ptr [edi + 030h]
fdiv dword ptr [edi + 040h]
fmul dword ptr ds:[unk_8710b0]
fadd dword ptr [edi - 074h]
fst dword ptr [edi - 074h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 041h
jne near ptr loc_6a4acf
mov ecx, dword ptr ds:[unk_870fd0]
mov dword ptr [edi - 074h], ecx
jmp near ptr loc_6a4acf
loc_6a48e7:
fld dword ptr [edi - 074h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a49bb
movzx edx, byte ptr [ebp]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
jne near ptr loc_6a49bb
cmp word ptr [esi + 022h], 01B0h
je near ptr loc_6a49bb
mov eax, dword ptr [esi + 038Ch]
fld dword ptr ds:[unk_8710b4]
test eax, 0200000h
je short loc_6a493c
fstp st(0)
fld dword ptr ds:[unk_8710bc]
jmp short loc_6a494b
loc_6a493c:
test eax, 0100000h
je short loc_6a494b
fstp st(0)
fld dword ptr ds:[unk_8710b8]
loc_6a494b:
fld dword ptr [esp + 014h]
fdiv dword ptr ds:[unk_871030]
fmul dword ptr ds:[unk_858cb0]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fmul dword ptr ds:[unk_858cb0]
fsubp st(1), st(0)
fld dword ptr ds:[unk_858ee8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6a4986
fstp st(0)
fld dword ptr ds:[unk_858ee8]
loc_6a4986:
fld dword ptr [edi + 040h]
fsub dword ptr [edi + 030h]
fdiv dword ptr [edi + 040h]
fmul st(0), st(1)
fmulp st(2), st(0)
fxch st(1)
fadd dword ptr [edi - 074h]
fstp st(1)
fst dword ptr [edi - 074h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 041h
jne near ptr loc_6a4acf
mov eax, dword ptr ds:[unk_870fd0]
mov dword ptr [edi - 074h], eax
jmp near ptr loc_6a4acf
loc_6a49bb:
fld dword ptr [edi - 074h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6a4acf
cmp byte ptr [ebp], 0B2h
jne near ptr loc_6a4acf
test ebx, ebx
je short loc_6a49e2
cmp ebx, 2
jne short loc_6a49eb
loc_6a49e2:
mov ecx, dword ptr [esp + 018h]
fld dword ptr [ecx + 040h]
jmp short loc_6a49f2
loc_6a49eb:
mov edx, dword ptr [esp + 018h]
fld dword ptr [edx + 044h]
loc_6a49f2:
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr ds:[unk_8710c4]
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_8710c8]
fnstsw ax
test ah, 041h
jne short loc_6a4a1b
fld dword ptr [esp + 014h]
fdiv dword ptr ds:[unk_8710c8]
fmulp st(1), st(0)
loc_6a4a1b:
fld dword ptr ds:[fOne]
sub esp, 8
fdiv st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [edi - 020h]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi]
fadd dword ptr [edi - 020h]
fmul dword ptr [esp + 024h]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 024h]
fld dword ptr [edi]
add esp, 8
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6a4a83
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_6a4a9f
loc_6a4a83:
fld dword ptr [edi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6a4acd
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6a4acf
jmp short loc_6a4aa1
loc_6a4a9f:
fstp st(0)
loc_6a4aa1:
fld dword ptr [edi + 040h]
fsub dword ptr [edi + 030h]
fdiv dword ptr [edi + 040h]
fmul dword ptr ds:[unk_8710c0]
fsubr dword ptr [edi - 074h]
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
je short loc_6a4ac8
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_6a4ac8:
fstp dword ptr [edi - 074h]
jmp short loc_6a4acf
loc_6a4acd:
fstp st(0)
loc_6a4acf:
inc ebx
add edi, 4
add ebp, 02Ch
cmp ebx, 4
jl near ptr loc_6a4840
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
