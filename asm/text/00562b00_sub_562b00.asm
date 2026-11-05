.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK4CPed7IsAliveEv:near
extern fOne:byte
public sub_562b00
public loc_562b24
public loc_562b3a
public loc_562b3d
public loc_562b80
public loc_562b86
public loc_562ba6
public loc_562bbc
public loc_562bbf
public loc_562bf9
public loc_562bfb
public loc_562c03
.text segment byte public use32 'CODE'
sub_562b00:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
xor ebp, ebp
test eax, eax
push edi
mov dword ptr [esp + 010h], 03F800000h
je short loc_562b80
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_562b24
lea esi, [eax + 4]
loc_562b24:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_562b3a
lea eax, [ecx + 030h]
jmp short loc_562b3d
loc_562b3a:
add eax, 4
loc_562b3d:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_562b80
mov dword ptr [esp + 010h], 03F800000h
loc_562b80:
mov ebx, dword ptr [esp + 01Ch]
xor esi, esi
loc_562b86:
mov ecx, dword ptr [ebx + esi*4]
test ecx, ecx
je short loc_562bfb
call near ptr _ZNK4CPed7IsAliveEv
test al, al
mov eax, dword ptr [ebx + esi*4]
je short loc_562c03
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_562ba6
lea edi, [eax + 4]
loc_562ba6:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_562bbc
lea eax, [ecx + 030h]
jmp short loc_562bbf
loc_562bbc:
add eax, 4
loc_562bbf:
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_562bf9
mov ebp, dword ptr [ebx + esi*4]
fstp dword ptr [esp + 010h]
jmp short loc_562bfb
loc_562bf9:
fstp st(0)
loc_562bfb:
inc esi
cmp esi, 0Ah
jl short loc_562b86
mov eax, ebp
loc_562c03:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
