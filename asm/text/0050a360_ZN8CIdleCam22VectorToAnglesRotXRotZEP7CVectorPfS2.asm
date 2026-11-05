.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
public _ZN8CIdleCam22VectorToAnglesRotXRotZEP7CVectorPfS2_
.text segment byte public use32 'CODE'
_ZN8CIdleCam22VectorToAnglesRotXRotZEP7CVectorPfS2_:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push eax
push ecx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fadd dword ptr ds:[_Pi]
mov edx, dword ptr [esp + 018h]
add esp, 8
fstp dword ptr [edx]
mov eax, dword ptr [esi + 8]
fld dword ptr [esi + 4]
push eax
fld dword ptr [esi]
push ecx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 014h]
add esp, 8
fstp dword ptr [ecx]
pop esi
ret 0Ch
db 090h
.text ends
end
