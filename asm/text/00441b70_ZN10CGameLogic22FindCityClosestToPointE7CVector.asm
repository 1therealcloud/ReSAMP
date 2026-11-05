.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859838:byte
extern unk_85983c:byte
extern unk_859840:byte
extern unk_859844:byte
extern unk_859848:byte
extern unk_85984c:byte
public _ZN10CGameLogic22FindCityClosestToPointE7CVector
public loc_441bd6
public loc_441c0c
.text segment byte public use32 'CODE'
_ZN10CGameLogic22FindCityClosestToPointE7CVector:
push ecx
fld dword ptr [esp + 8]
mov ecx, 1
fsub dword ptr ds:[unk_85984c]
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_859848]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_859844]
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_859840]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_441bd6
fstp st(0)
mov ecx, 3
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_441bd6:
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_85983c]
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_859838]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
mov eax, 2
jnp short loc_441c0c
mov eax, ecx
loc_441c0c:
pop ecx
ret
db 090h,090h
.text ends
end
