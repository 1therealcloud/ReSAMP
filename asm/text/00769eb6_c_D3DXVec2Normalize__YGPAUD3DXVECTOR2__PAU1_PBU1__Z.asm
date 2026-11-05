.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
extern fOne:byte
extern unk_877728:byte
public ?c_D3DXVec2Normalize@@YGPAUD3DXVECTOR2@@PAU1@PBU1@@Z
public loc_769ef9
public loc_769efe
public loc_769f33
public loc_769f3c
.text segment byte public use32 'CODE'
?c_D3DXVec2Normalize@@YGPAUD3DXVECTOR2@@PAU1@PBU1@@Z:
push ebp
mov ebp, esp
push ecx
push ecx
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 4]
push ecx
fld dword ptr [ecx]
push ecx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [ebp + 0Ch]
fstp st(0)
fstp st(0)
fld1
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 0Ch]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
je short loc_769efe
mov eax, dword ptr [ebp + 8]
cmp eax, ecx
je short loc_769f3c
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx + 4]
loc_769ef9:
mov dword ptr [eax + 4], ecx
jmp short loc_769f3c
loc_769efe:
fld dword ptr [ebp + 0Ch]
fcomp dword ptr ds:[unk_877728]
fnstsw ax
test ah, 041h
mov eax, dword ptr [ebp + 8]
jne short loc_769f33
fld dword ptr [ebp + 0Ch]
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [ebp - 8]
fmul dword ptr [ecx + 4]
mov ecx, dword ptr [ebp - 8]
mov dword ptr [eax], ecx
fstp dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 4]
jmp short loc_769ef9
loc_769f33:
fldz
fstp dword ptr [eax]
fldz
fstp dword ptr [eax + 4]
loc_769f3c:
leave
ret 8
.text ends
end
