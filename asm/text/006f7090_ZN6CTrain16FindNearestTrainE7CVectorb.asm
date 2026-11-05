.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CTrain16FindNearestTrainE7CVectorb
public loc_6f70c0
public loc_6f70ea
public loc_6f70ed
public loc_6f7126
public loc_6f712e
public loc_6f7130
public loc_6f7136
.text segment byte public use32 'CODE'
_ZN6CTrain16FindNearestTrainE7CVectorb:
push ecx
push ebx
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [edi + 8]
xor ebx, ebx
test edx, edx
mov dword ptr [esp + 8], 04B189680h
je near ptr loc_6f7136
push ebp
mov ebp, dword ptr [edi + 4]
push esi
mov esi, edx
imul esi, esi, 0A18h
jmp short loc_6f70c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6f70c0:
mov al, byte ptr [edx + ebp*1 - 1]
dec edx
sub esi, 0A18h
test al, al
js short loc_6f7130
mov ecx, dword ptr [edi]
add ecx, esi
je short loc_6f7130
cmp dword ptr [ecx + 0590h], 6
jne short loc_6f7130
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6f70ea
add eax, 030h
jmp short loc_6f70ed
loc_6f70ea:
lea eax, [ecx + 4]
loc_6f70ed:
fld dword ptr [eax]
fsub dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6f712e
mov al, byte ptr [esp + 024h]
test al, al
je short loc_6f7126
test byte ptr [ecx + 05B8h], 8
je short loc_6f712e
loc_6f7126:
fstp dword ptr [esp + 010h]
mov ebx, ecx
jmp short loc_6f7130
loc_6f712e:
fstp st(0)
loc_6f7130:
test edx, edx
jne short loc_6f70c0
pop esi
pop ebp
loc_6f7136:
pop edi
mov eax, ebx
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
