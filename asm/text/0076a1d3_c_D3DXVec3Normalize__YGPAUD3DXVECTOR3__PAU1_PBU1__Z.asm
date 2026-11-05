.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
extern fOne:byte
extern unk_877728:byte
public ?c_D3DXVec3Normalize@@YGPAUD3DXVECTOR3@@PAU1@PBU1@@Z
public loc_76a21d
public loc_76a224
public loc_76a25c
public loc_76a26a
.text segment byte public use32 'CODE'
?c_D3DXVec3Normalize@@YGPAUD3DXVECTOR3@@PAU1@PBU1@@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
push esi
mov esi, dword ptr [ebp + 0Ch]
fld dword ptr [esi + 8]
push edi
fld dword ptr [esi + 4]
push ecx
fld dword ptr [esi]
push ecx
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
je short loc_76a224
mov eax, dword ptr [ebp + 8]
cmp eax, esi
je short loc_76a26a
loc_76a21d:
mov edi, eax
movsd
movsd
movsd
jmp short loc_76a26a
loc_76a224:
fld dword ptr [ebp + 0Ch]
fcomp dword ptr ds:[unk_877728]
fnstsw ax
test ah, 041h
mov eax, dword ptr [ebp + 8]
jne short loc_76a25c
fld dword ptr [ebp + 0Ch]
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [ebp - 0Ch]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [ebp - 8]
fmul dword ptr [esi + 8]
lea esi, [ebp - 0Ch]
fstp dword ptr [ebp - 4]
jmp short loc_76a21d
loc_76a25c:
fldz
fstp dword ptr [eax]
fldz
fstp dword ptr [eax + 4]
fldz
fstp dword ptr [eax + 8]
loc_76a26a:
pop edi
pop esi
leave
ret 8
.text ends
end
