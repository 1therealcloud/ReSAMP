.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
extern unk_87772c:byte
public ?c_D3DXQuaternionInverse@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z
public loc_76933f
public loc_76934f
public loc_769352
.text segment byte public use32 'CODE'
?c_D3DXQuaternionInverse@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z:
push ebp
mov ebp, esp
mov edx, dword ptr [ebp + 0Ch]
fld dword ptr [edx + 0Ch]
mov ecx, dword ptr [ebp + 8]
fld dword ptr [edx + 8]
fld dword ptr [edx + 4]
fld dword ptr [edx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fstp dword ptr [ebp + 0Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 0Ch]
fcomp dword ptr ds:[unk_87772c]
fnstsw ax
test ah, 041h
jne short loc_76933f
fld dword ptr [edx]
push ecx
fchs
push ecx
fstp dword ptr [ecx]
fld dword ptr [edx + 4]
fchs
fstp dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fchs
fstp dword ptr [ecx + 8]
mov eax, dword ptr [edx + 0Ch]
fld1
mov dword ptr [ecx + 0Ch], eax
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 0Ch]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
jne short loc_769352
fld1
fdiv dword ptr [ebp + 0Ch]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fld st(0)
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
fld st(0)
fmul dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
fmul dword ptr [ecx + 0Ch]
jmp short loc_76934f
loc_76933f:
fldz
fstp dword ptr [ecx]
fldz
fstp dword ptr [ecx + 4]
fldz
fstp dword ptr [ecx + 8]
fldz
loc_76934f:
fstp dword ptr [ecx + 0Ch]
loc_769352:
mov eax, ecx
pop ebp
ret 8
.text ends
end
