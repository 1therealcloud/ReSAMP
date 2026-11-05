.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern _ceil:near
extern unk_858b90:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_859f60:byte
extern unk_85b324:byte
extern unk_866fbc:byte
public _ZN4CPed31SpecialEntityCalcCollisionStepsERbS0_
public loc_5e3eef
public loc_5e3f5a
public loc_5e3f5e
public loc_5e3f73
public loc_5e3fa2
public loc_5e3fa8
public loc_5e3fbe
public loc_5e3fdd
public loc_5e3fdf
.text segment byte public use32 'CODE'
_ZN4CPed31SpecialEntityCalcCollisionStepsERbS0_:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0FCh]
test eax, eax
mov dl, 1
jne near ptr loc_5e3fdd
mov ecx, dword ptr [esi + 0480h]
test ecx, ecx
jne short loc_5e3eef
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
fcomp dword ptr ds:[unk_85b324]
fstp st(0)
fnstsw ax
fstp st(0)
db 084h,0E2h ; test dl, ah
fstp st(0)
jne near ptr loc_5e3fdd
loc_5e3eef:
fld dword ptr [esi + 04Ch]
sub esp, 8
test ecx, ecx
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
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
je near ptr loc_5e3fa8
mov eax, dword ptr [esi + 0568h]
test eax, eax
je short loc_5e3f73
fmul dword ptr ds:[unk_866fbc]
fst dword ptr [esp + 0Ch]
fstp qword ptr [esp]
call near ptr _ceil
fcomp dword ptr ds:[unk_858b90]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_5e3f5a
fld dword ptr ds:[unk_858b90]
call near ptr __ftol2
jmp short loc_5e3fbe
loc_5e3f5a:
fld dword ptr [esp + 4]
loc_5e3f5e:
sub esp, 8
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
jmp short loc_5e3fbe
loc_5e3f73:
fmul dword ptr ds:[unk_859f60]
fst dword ptr [esp + 0Ch]
fstp qword ptr [esp]
call near ptr _ceil
fcomp dword ptr ds:[unk_858ca0]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_5e3fa2
fld dword ptr ds:[unk_858ca0]
call near ptr __ftol2
jmp short loc_5e3fbe
loc_5e3fa2:
fld dword ptr [esp + 4]
jmp short loc_5e3f5e
loc_5e3fa8:
fmul dword ptr ds:[unk_858c80]
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
loc_5e3fbe:
mov ecx, dword ptr [esi + 0480h]
test ecx, ecx
jne short loc_5e3fdf
fld dword ptr [esi + 09Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esi + 09Ch]
pop esi
mov esp, ebp
pop ebp
ret 8
loc_5e3fdd:
mov al, dl
loc_5e3fdf:
pop esi
mov esp, ebp
pop ebp
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
