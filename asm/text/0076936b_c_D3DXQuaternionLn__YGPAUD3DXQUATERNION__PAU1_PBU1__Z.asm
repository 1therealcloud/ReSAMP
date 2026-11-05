.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
extern __CIacos:near
extern fOne:byte
public ?c_D3DXQuaternionLn@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z
public loc_7693c9
public loc_7693cc
public loc_7693dc
.text segment byte public use32 'CODE'
?c_D3DXQuaternionLn@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z:
push ebp
mov ebp, esp
push ecx
push esi
mov esi, dword ptr [ebp + 0Ch]
fld dword ptr [esi + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_7693c9
fld dword ptr [esi + 0Ch]
call near ptr __CIacos
fst dword ptr [ebp + 0Ch]
fsin
push ecx
push ecx
fstp dword ptr [ebp - 4]
fldz
fstp dword ptr [esp + 4]
fld dword ptr [ebp - 4]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
mov eax, dword ptr [ebp + 8]
jne short loc_7693cc
fld dword ptr [ebp + 0Ch]
fdiv dword ptr [ebp - 4]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [eax + 4]
fmul dword ptr [esi + 8]
fstp dword ptr [eax + 8]
jmp short loc_7693dc
loc_7693c9:
mov eax, dword ptr [ebp + 8]
loc_7693cc:
fld dword ptr [esi]
fstp dword ptr [eax]
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 8], ecx
loc_7693dc:
fldz
pop esi
fstp dword ptr [eax + 0Ch]
leave
ret 8
.text ends
end
