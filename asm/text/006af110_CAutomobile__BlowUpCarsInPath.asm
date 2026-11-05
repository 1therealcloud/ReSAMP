.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern unk_858b1c:byte
public CAutomobile__BlowUpCarsInPath
public loc_6af162
public loc_6af1a9
public loc_6af1b6
public loc_6af1c6
public loc_6af1c7
.text segment byte public use32 'CODE'
CAutomobile__BlowUpCarsInPath:
push edi
mov edi, ecx
fld dword ptr [edi + 04Ch]
fld dword ptr [edi + 048h]
fld dword ptr [edi + 044h]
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
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_6af1c7
test byte ptr [edi + 0868h], 020h
je short loc_6af1c7
mov al, byte ptr [edi + 0B9h]
push ebx
xor ebx, ebx
test al, al
jbe short loc_6af1c6
push esi
lea esi, [edi + 0BCh]
loc_6af162:
mov eax, dword ptr [esi]
test eax, eax
je short loc_6af1b6
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne short loc_6af1b6
cmp word ptr [eax + 022h], 01B0h
je short loc_6af1b6
test dword ptr [eax + 040h], 020000000h
jne short loc_6af1b6
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6af1a9
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [esi]
push eax
push edx
push 011h
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 010h
loc_6af1a9:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx]
push 0
push edi
call dword ptr [eax + 0A4h]
loc_6af1b6:
movzx ecx, byte ptr [edi + 0B9h]
inc ebx
add esi, 4
cmp ebx, ecx
jl short loc_6af162
pop esi
loc_6af1c6:
pop ebx
loc_6af1c7:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
