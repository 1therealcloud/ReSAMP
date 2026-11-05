.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern __ftol2:near
extern _ceil:near
extern sub_538ad0:near
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_859f60:byte
extern unk_85b324:byte
extern unk_866fbc:byte
extern unk_866fc0:byte
extern unk_8d0a28:byte
public _ZN7CObject31SpecialEntityCalcCollisionStepsERbS0_
public loc_5a033a
public loc_5a0342
public loc_5a036d
public loc_5a0375
public loc_5a038a
public loc_5a038c
public loc_5a03ca
public loc_5a045f
public loc_5a047b
public loc_5a0495
public loc_5a05d3
public loc_5a0602
public loc_5a0646
public loc_5a066d
public loc_5a0686
public loc_5a06ca
public loc_5a0748
public loc_5a074a
.text segment byte public use32 'CODE'
_ZN7CObject31SpecialEntityCalcCollisionStepsERbS0_:
sub esp, 028h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test al, al
push edi
mov bl, 1
js near ptr loc_5a06ca
mov ecx, dword ptr [esi + 0160h]
mov cl, byte ptr [ecx + 01Dh]
cmp cl, 5
je near ptr loc_5a06ca
test al, 020h
je near ptr loc_5a03ca
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, esi
mov edi, eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [edi + 0Ch]
fld dword ptr [eax + 010h]
fcompp
mov ecx, esi
fnstsw ax
test ah, 5
jp short loc_5a033a
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 0Ch]
jmp short loc_5a0342
loc_5a033a:
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 010h]
loc_5a0342:
fstp dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, esi
mov edi, eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 4]
fcomp dword ptr [edi]
mov ecx, esi
fnstsw ax
test ah, 041h
jne short loc_5a036d
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax]
jmp short loc_5a0375
loc_5a036d:
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 4]
loc_5a0375:
fld st(0)
fchs
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_5a038a
fstp dword ptr [esp + 0Ch]
jmp short loc_5a038c
loc_5a038a:
fstp st(0)
loc_5a038c:
fld dword ptr [esp + 0Ch]
fmul dword ptr [esi + 058h]
fabs
fcom dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_5a0748
fmul dword ptr ds:[unk_85862c]
sub esp, 8
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
mov bl, al
pop edi
pop esi
pop ebx
add esp, 028h
ret 8
loc_5a03ca:
test al, 040h
je near ptr loc_5a047b
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [esi + 014h]
push eax
push edx
lea eax, [esp + 024h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
lea eax, [esp + 01Ch]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcom dword ptr ds:[unk_866fc0]
fnstsw ax
test ah, 1
jne near ptr loc_5a0748
fsqrt
fmul dword ptr ds:[unk_866fbc]
loc_5a045f:
push ecx
fstp dword ptr [esp]
call near ptr sub_538ad0
add esp, 4
call near ptr __ftol2
mov bl, al
pop edi
pop esi
pop ebx
add esp, 028h
ret 8
loc_5a047b:
cmp byte ptr [esi + 013Ch], 3
mov eax, 02000h
jne short loc_5a0495
test dword ptr [esi + 0140h], eax
je near ptr loc_5a074a
loc_5a0495:
cmp cl, 1
jne near ptr loc_5a0602
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 010h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 014h]
push ecx
push eax
lea edx, [esp + 030h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 028h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 014h]
push ecx
push eax
lea edx, [esp + 03Ch]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 028h]
add esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [ecx + 4], eax
lea eax, [esp + 034h]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 01Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], eax
lea eax, [esp + 034h]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 010h]
mov dword ptr [esp + 024h], eax
call near ptr CVector__MagnitudeSqr
lea ecx, [esp + 01Ch]
fstp dword ptr [esp + 0Ch]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr [esp + 0Ch]
lea ecx, [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_5a05d3
lea ecx, [esp + 01Ch]
loc_5a05d3:
call near ptr CVector__MagnitudeSqr
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcom dword ptr ds:[unk_85b324]
fnstsw ax
test ah, 1
jne near ptr loc_5a0748
fsqrt
fmul dword ptr ds:[unk_859f60]
jmp near ptr loc_5a045f
loc_5a0602:
test dword ptr [esi + 0140h], eax
jne short loc_5a0646
cmp cl, 2
je short loc_5a0646
cmp cl, 4
je short loc_5a0646
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcom dword ptr ds:[unk_85b324]
fnstsw ax
test ah, 1
jne near ptr loc_5a0748
fsqrt
fmul dword ptr ds:[unk_859f60]
jmp near ptr loc_5a045f
loc_5a0646:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, eax
fld dword ptr [ecx + 0Ch]
fsub dword ptr [ecx]
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx + 4]
fst dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5a066d
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_5a066d:
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 8]
fst dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5a0686
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_5a0686:
fld dword ptr ds:[unk_8d0a28]
lea ecx, [esi + 044h]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
call near ptr CVector__MagnitudeSqr
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fld st(1)
fcompp
fnstsw ax
test ah, 1
jne near ptr loc_5a0748
fsqrt
fdiv dword ptr [esp + 0Ch]
jmp near ptr loc_5a045f
loc_5a06ca:
fld dword ptr [esi + 04Ch]
movsx ecx, word ptr [esi + 022h]
fld dword ptr [esi + 048h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fld dword ptr [esi + 044h]
mov ecx, dword ptr [edx + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr [esp + 0Ch]
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 024h]
fld st(0)
fmul st(0), st(1)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 1
jne short loc_5a074a
fld dword ptr [ecx + 024h]
sub esp, 8
fld dword ptr [esp + 014h]
fsqrt
fdiv st(0), st(1)
fstp qword ptr [esp]
fstp st(0)
call near ptr _ceil
add esp, 8
call near ptr __ftol2
mov bl, al
pop edi
pop esi
pop ebx
add esp, 028h
ret 8
loc_5a0748:
fstp st(0)
loc_5a074a:
pop edi
pop esi
mov al, bl
pop ebx
add esp, 028h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
