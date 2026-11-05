.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager15FindNearestFireERK7CVectorbb:near
extern gFireManager:byte
extern unk_86c918:byte
public sub_697600
public loc_697611
public loc_697614
public loc_697635
public loc_697638
public loc_69767a
.text segment byte public use32 'CODE'
sub_697600:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_697611
add eax, 030h
jmp short loc_697614
loc_697611:
lea eax, [esi + 4]
loc_697614:
push 0
push 0
push eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager15FindNearestFireERK7CVectorbb
mov ecx, eax
test ecx, ecx
je short loc_69767a
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_697635
add eax, 030h
jmp short loc_697638
loc_697635:
lea eax, [esi + 4]
loc_697638:
fld dword ptr [eax]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 0Ch]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_86c918]
fmul dword ptr ds:[unk_86c918]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_69767a
xor eax, eax
pop esi
ret 4
loc_69767a:
mov eax, ecx
pop esi
ret 4
.text ends
end
