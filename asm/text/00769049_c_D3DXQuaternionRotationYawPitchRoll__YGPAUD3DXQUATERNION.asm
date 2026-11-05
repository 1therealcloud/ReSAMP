.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public ?c_D3DXQuaternionRotationYawPitchRoll@@YGPAUD3DXQUATERNION@@PAU1@MMM@Z
.text segment byte public use32 'CODE'
?c_D3DXQuaternionRotationYawPitchRoll@@YGPAUD3DXQUATERNION@@PAU1@MMM@Z:
push ebp
mov ebp, esp
sub esp, 020h
fld dword ptr [ebp + 014h]
lea eax, [ebp - 4]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [ebp - 01Ch], eax
lea eax, [ebp + 014h]
mov dword ptr [ebp - 020h], eax
fstp dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 020h]
mov edx, dword ptr [ebp - 01Ch]
fld dword ptr [ebp - 018h]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld dword ptr [ebp + 010h]
lea eax, [ebp - 0Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [ebp - 020h], eax
lea eax, [ebp - 014h]
mov dword ptr [ebp - 01Ch], eax
fstp dword ptr [ebp + 010h]
mov eax, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebp - 020h]
fld dword ptr [ebp + 010h]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld dword ptr [ebp + 0Ch]
lea eax, [ebp - 8]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [ebp - 020h], eax
lea eax, [ebp - 010h]
mov dword ptr [ebp - 01Ch], eax
fstp dword ptr [ebp + 010h]
mov eax, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebp - 020h]
fld dword ptr [ebp + 010h]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld dword ptr [ebp - 010h]
mov eax, dword ptr [ebp + 8]
fmul dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 8]
fmul dword ptr [ebp - 014h]
fld dword ptr [ebp - 4]
fmul st(0), st(1)
fld st(2)
fmul dword ptr [ebp + 014h]
faddp st(1), st(0)
fstp dword ptr [eax]
fld st(1)
fmul dword ptr [ebp - 4]
fld st(1)
fmul dword ptr [ebp + 014h]
fsubp st(1), st(0)
fstp dword ptr [eax + 4]
fstp st(0)
fstp st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 014h]
fld st(1)
fmul dword ptr [ebp + 014h]
fld st(1)
fmul dword ptr [ebp - 4]
fsubp st(1), st(0)
fstp dword ptr [eax + 8]
fmul dword ptr [ebp + 014h]
fld st(1)
fmul dword ptr [ebp - 4]
faddp st(1), st(0)
fstp dword ptr [eax + 0Ch]
fstp st(0)
leave
ret 010h
.text ends
end
