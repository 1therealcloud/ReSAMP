.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
public ?c_D3DXQuaternionExp@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z
public loc_769470
public loc_76948a
.text segment byte public use32 'CODE'
?c_D3DXQuaternionExp@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z:
push ebp
mov ebp, esp
push ecx
push ecx
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 8]
push esi
fld dword ptr [ecx + 4]
mov esi, dword ptr [ebp + 8]
fld dword ptr [ecx]
lea eax, [esi + 0Ch]
fld st(0)
mov dword ptr [ebp + 8], eax
fmul st(0), st(1)
lea eax, [ebp + 0Ch]
fld st(2)
mov dword ptr [ebp - 8], eax
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 8]
mov edx, dword ptr [ebp + 8]
fld dword ptr [ebp - 4]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fldz
push ecx
push ecx
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 0Ch]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
je short loc_769470
cmp esi, ecx
je short loc_76948a
mov eax, dword ptr [ecx]
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [esi + 8], eax
jmp short loc_76948a
loc_769470:
fld dword ptr [ebp + 0Ch]
fdiv dword ptr [ebp - 4]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [esi]
fld st(0)
fmul dword ptr [ecx + 4]
fstp dword ptr [esi + 4]
fmul dword ptr [ecx + 8]
fstp dword ptr [esi + 8]
loc_76948a:
mov eax, esi
pop esi
leave
ret 8
.text ends
end
