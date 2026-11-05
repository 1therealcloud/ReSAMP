.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
extern _D3DXQuaternionSlerp@16:near
public ?c_D3DXQuaternionBaryCentric@@YGPAUD3DXQUATERNION@@PAU1@PBU1@11MM@Z
public loc_7696ab
public loc_7696f1
.text segment byte public use32 'CODE'
?c_D3DXQuaternionBaryCentric@@YGPAUD3DXQUATERNION@@PAU1@PBU1@11MM@Z:
push ebp
mov ebp, esp
sub esp, 020h
fld dword ptr [ebp + 018h]
push esi
fadd dword ptr [ebp + 01Ch]
push ecx
push ecx
fstp dword ptr [ebp + 018h]
fldz
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 018h]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
je short loc_7696ab
mov esi, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp + 8], esi
je short loc_7696f1
push edi
mov edi, dword ptr [ebp + 8]
movsd
movsd
movsd
movsd
pop edi
jmp short loc_7696f1
loc_7696ab:
fld dword ptr [ebp + 018h]
push ecx
fstp dword ptr [esp]
push dword ptr [ebp + 010h]
lea eax, [ebp - 020h]
push dword ptr [ebp + 0Ch]
push eax
call near ptr _D3DXQuaternionSlerp@16
fld dword ptr [ebp + 018h]
push ecx
fstp dword ptr [esp]
push dword ptr [ebp + 014h]
lea eax, [ebp - 010h]
push dword ptr [ebp + 0Ch]
push eax
call near ptr _D3DXQuaternionSlerp@16
fld dword ptr [ebp + 01Ch]
fdiv dword ptr [ebp + 018h]
push ecx
lea eax, [ebp - 010h]
fstp dword ptr [esp]
push eax
lea eax, [ebp - 020h]
push eax
push dword ptr [ebp + 8]
call near ptr _D3DXQuaternionSlerp@16
loc_7696f1:
mov eax, dword ptr [ebp + 8]
pop esi
leave
ret 018h
.text ends
end
