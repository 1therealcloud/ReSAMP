.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c10IsPtInsideEP5RwV3dfff:near
extern unk_858628:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_5929f0
public loc_592a04
public loc_592a09
public loc_592a88
public loc_592a8f
.text segment byte public use32 'CODE'
sub_5929f0:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 018h
test eax, eax
push esi
mov esi, ecx
je short loc_592a04
add eax, 030h
jmp short loc_592a09
loc_592a04:
mov eax, offset unk_b6f02c
loc_592a09:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 0
push 040A00000h
mov dword ptr [esp + 0Ch], ecx
push 040A00000h
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN10Interior_c10IsPtInsideEP5RwV3dfff
test al, al
jne short loc_592a88
mov edx, dword ptr [esi + 014h]
mov al, byte ptr [edx + 5]
test al, al
jle short loc_592a8f
fld dword ptr [esp + 4]
add esi, 0400h
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
mov dword ptr [esp + 010h], eax
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 8]
mov dword ptr [esp + 014h], ecx
fsub dword ptr [esp + 014h]
mov dword ptr [esp + 018h], edx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_592a8f
loc_592a88:
mov al, 1
pop esi
add esp, 018h
ret
loc_592a8f:
xor al, al
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
