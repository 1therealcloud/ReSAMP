.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity11GetColModelEv:near
extern __ftol2:near
extern _ceil:near
extern fOne:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858ce8:byte
extern unk_858fa0:byte
extern unk_859f60:byte
extern unk_866fbc:byte
extern unk_871e30:byte
extern unk_871e34:byte
public _ZN8CVehicle31SpecialEntityCalcCollisionStepsERbS0_
public loc_6d0ea5
public loc_6d0f0a
public loc_6d0f12
public loc_6d0f2b
public loc_6d0f31
public loc_6d0fcd
public loc_6d1028
public loc_6d1037
public loc_6d1055
public loc_6d1069
.text segment byte public use32 'CODE'
_ZN8CVehicle31SpecialEntityCalcCollisionStepsERbS0_:
push ecx
push ebx
push esi
mov esi, ecx
test byte ptr [esi + 040h], 4
mov bl, 1
je short loc_6d0ea5
pop esi
mov al, bl
pop ebx
pop ecx
ret 8
loc_6d0ea5:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
fstp dword ptr [esp + 8]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_871e34]
fnstsw ax
test ah, 1
jne near ptr loc_6d1069
fld dword ptr [esp + 8]
mov al, byte ptr [esi + 036h]
fsqrt
sub esp, 8
test al, 0F8h
jne short loc_6d0f12
cmp dword ptr [esi + 0590h], 9
jne short loc_6d0f0a
fmul dword ptr ds:[unk_866fbc]
jmp short loc_6d0f31
loc_6d0f0a:
fmul dword ptr ds:[unk_858c80]
jmp short loc_6d0f31
loc_6d0f12:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_871e30]
fnstsw ax
test ah, 041h
jne short loc_6d0f2b
fmul dword ptr ds:[unk_859f60]
jmp short loc_6d0f31
loc_6d0f2b:
fmul dword ptr ds:[unk_858fa0]
loc_6d0f31:
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
mov ecx, esi
mov bl, al
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 014h]
fmul dword ptr [ecx + 018h]
mov edx, eax
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [edx + 010h]
fsub dword ptr [edx + 4]
fdivp st(1), st(0)
fld dword ptr [edx + 0Ch]
fsub dword ptr [edx]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fdiv dword ptr [esp + 8]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6d0fcd
fstp st(0)
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fdiv dword ptr [esp + 8]
loc_6d0fcd:
fld dword ptr [edx + 014h]
fsub dword ptr [edx + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 028h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fdiv dword ptr [esp + 8]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6d1028
fstp st(0)
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 028h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fdiv dword ptr [esp + 8]
loc_6d1028:
cmp dword ptr [esi + 0590h], 9
jne short loc_6d1037
fmul dword ptr ds:[unk_858ce8]
loc_6d1037:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6d1055
mov eax, dword ptr [esp + 010h]
fstp st(0)
mov byte ptr [eax], 1
pop esi
mov al, bl
pop ebx
pop ecx
ret 8
loc_6d1055:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_6d1069
mov ecx, dword ptr [esp + 014h]
mov byte ptr [ecx], 1
loc_6d1069:
pop esi
mov al, bl
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
