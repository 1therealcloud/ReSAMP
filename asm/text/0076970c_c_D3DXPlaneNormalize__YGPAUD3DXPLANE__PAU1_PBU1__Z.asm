.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
extern fOne:byte
extern unk_877728:byte
public ?c_D3DXPlaneNormalize@@YGPAUD3DXPLANE@@PAU1@PBU1@@Z
public loc_76975c
public loc_769795
public loc_7697a5
public loc_7697a8
.text segment byte public use32 'CODE'
?c_D3DXPlaneNormalize@@YGPAUD3DXPLANE@@PAU1@PBU1@@Z:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 0Ch]
fld dword ptr [esi + 8]
push ecx
fld dword ptr [esi + 4]
push ecx
fld dword ptr [esi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [ebp + 0Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld1
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 0Ch]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
je short loc_76975c
mov eax, dword ptr [ebp + 8]
cmp eax, esi
je short loc_7697a8
push edi
mov edi, eax
movsd
movsd
movsd
movsd
pop edi
jmp short loc_7697a8
loc_76975c:
fld dword ptr [ebp + 0Ch]
fcomp dword ptr ds:[unk_877728]
fnstsw ax
test ah, 041h
mov eax, dword ptr [ebp + 8]
jne short loc_769795
fld dword ptr [ebp + 0Ch]
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [eax + 4]
fld st(0)
fmul dword ptr [esi + 8]
fstp dword ptr [eax + 8]
fmul dword ptr [esi + 0Ch]
jmp short loc_7697a5
loc_769795:
fldz
fstp dword ptr [eax]
fldz
fstp dword ptr [eax + 4]
fldz
fstp dword ptr [eax + 8]
fldz
loc_7697a5:
fstp dword ptr [eax + 0Ch]
loc_7697a8:
pop esi
pop ebp
ret 8
.text ends
end
