.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager15FindNearestFireERK7CVectorbb:near
extern gFireManager:byte
extern unk_858628:byte
public sub_659990
public loc_6599a1
public loc_6599a4
public loc_6599c5
public loc_6599c8
public loc_659a02
.text segment byte public use32 'CODE'
sub_659990:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6599a1
add eax, 030h
jmp short loc_6599a4
loc_6599a1:
lea eax, [esi + 4]
loc_6599a4:
push 1
push 0
push eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager15FindNearestFireERK7CVectorbb
mov ecx, eax
test ecx, ecx
je short loc_659a02
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6599c5
add eax, 030h
jmp short loc_6599c8
loc_6599c5:
lea eax, [esi + 4]
loc_6599c8:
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
fcomp dword ptr ds:[unk_858628]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_659a02
mov eax, ecx
pop esi
ret 4
loc_659a02:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
