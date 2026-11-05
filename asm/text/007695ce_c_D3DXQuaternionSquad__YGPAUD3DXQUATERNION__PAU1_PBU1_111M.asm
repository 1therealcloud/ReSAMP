.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXQuaternionSlerp@16:near
public ?c_D3DXQuaternionSquad@@YGPAUD3DXQUATERNION@@PAU1@PBU1@111M@Z
.text segment byte public use32 'CODE'
?c_D3DXQuaternionSquad@@YGPAUD3DXQUATERNION@@PAU1@PBU1@111M@Z:
push ebp
mov ebp, esp
sub esp, 020h
fld dword ptr [ebp + 01Ch]
push ecx
fstp dword ptr [esp]
push dword ptr [ebp + 018h]
lea eax, [ebp - 020h]
push dword ptr [ebp + 0Ch]
push eax
call near ptr _D3DXQuaternionSlerp@16
fld dword ptr [ebp + 01Ch]
push ecx
fstp dword ptr [esp]
push dword ptr [ebp + 014h]
lea eax, [ebp - 010h]
push dword ptr [ebp + 010h]
push eax
call near ptr _D3DXQuaternionSlerp@16
fld1
fsub dword ptr [ebp + 01Ch]
push ecx
lea eax, [ebp - 010h]
fmul dword ptr [ebp + 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp]
push eax
lea eax, [ebp - 020h]
push eax
push dword ptr [ebp + 8]
call near ptr _D3DXQuaternionSlerp@16
mov eax, dword ptr [ebp + 8]
leave
ret 018h
.text ends
end
