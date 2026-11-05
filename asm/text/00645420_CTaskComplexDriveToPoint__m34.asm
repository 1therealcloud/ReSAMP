.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed:near
extern __ftol2:near
extern sub_41ce30:near
extern sub_41cfb0:near
extern sub_41d0e0:near
extern sub_41d210:near
extern sub_6452c0:near
extern unk_86e6a4:byte
public CTaskComplexDriveToPoint__m34
public loc_645438
public loc_64543b
public loc_645498
public loc_6454cd
public loc_6454e5
public loc_64550d
public loc_64551c
public loc_64553a
public loc_645558
public loc_645576
public loc_64558b
public loc_645594
.text segment byte public use32 'CODE'
CTaskComplexDriveToPoint__m34:
push ebx
push ebp
push esi
mov esi, ecx
mov ebp, dword ptr [esi + 8]
push edi
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_645438
add eax, 030h
jmp short loc_64543b
loc_645438:
lea eax, [edi + 4]
loc_64543b:
fld dword ptr [esi + 024h]
lea ebx, [esi + 024h]
fsub dword ptr [eax]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esi + 034h]
fnstsw ax
test ah, 5
jp short loc_645498
mov eax, dword ptr [esp + 014h]
fstp st(0)
push eax
mov byte ptr [edi + 03BAh], 0
push 0516h
mov ecx, esi
mov byte ptr [esi + 038h], 1
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
pop edi
pop esi
mov ebp, eax
pop ebp
pop ebx
ret 4
loc_645498:
fcomp dword ptr ds:[unk_86e6a4]
fnstsw ax
test ah, 5
jp short loc_6454cd
mov al, byte ptr [edi + 03BAh]
test al, al
jne short loc_6454cd
mov ecx, dword ptr [esp + 014h]
push ecx
push 0516h
mov ecx, esi
mov byte ptr [esi + 038h], 1
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
pop edi
pop esi
mov ebp, eax
pop ebp
pop ebx
ret 4
loc_6454cd:
mov al, byte ptr [edi + 03D0h]
test al, al
jne short loc_6454e5
fld dword ptr [esi + 010h]
call near ptr __ftol2
mov byte ptr [edi + 03D0h], al
loc_6454e5:
mov edi, dword ptr [esp + 014h]
push edi
mov ecx, esi
call near ptr sub_6452c0
test al, al
je short loc_64550d
push edi
push 0516h
mov byte ptr [esi + 038h], 1
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
pop edi
pop esi
mov ebp, eax
pop ebp
pop ebx
ret 4
loc_64550d:
mov eax, dword ptr [esi + 030h]
cmp eax, 3
db 077h,076h ; ja 0x64558b
db 0FFh,024h,085h,094h,055h,064h,00h ; jmp dword ptr [eax*4 + 0x645594]
loc_64551c:
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [esi + 0Ch]
push 0
push edx
push ebx
push eax
call near ptr sub_41ce30
fstp st(0)
add esp, 010h
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
loc_64553a:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 0Ch]
push 0
push ecx
push ebx
push edx
call near ptr sub_41cfb0
fstp st(0)
add esp, 010h
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
loc_645558:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 0Ch]
push 0
push eax
push ebx
push ecx
call near ptr sub_41d0e0
fstp st(0)
add esp, 010h
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
loc_645576:
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [esi + 0Ch]
push 0
push edx
push ebx
push eax
call near ptr sub_41d210
fstp st(0)
add esp, 010h
loc_64558b:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
loc_645594:
dd offset loc_64551c
db 058h,055h,064h,00h,03Ah,055h,064h,00h,076h,055h,064h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
