.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _sub_42CBD0
public loc_42cbf0
public loc_42cc32
public loc_42cc3f
public loc_42cc83
public loc_42cc8b
public loc_42cc95
public loc_42cca0
public loc_42cca8
.text segment byte public use32 'CODE'
_sub_42CBD0:
sub esp, 0Ch
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
db 0Fh,084h,0A3h,00h,00h,00h ; je 0x42cc8b
mov ebp, edi
imul ebp, ebp, 0A18h
loc_42cbf0:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 0A18h
test cl, cl
db 0Fh,088h,07Dh,00h,00h,00h ; js 0x42cc83
mov eax, dword ptr [ebx]
add eax, ebp
db 074h,077h ; je 0x42cc83
test byte ptr [eax + 0428h], 1
db 074h,06Eh ; je 0x42cc83
movsx ecx, byte ptr [eax + 03BAh]
add ecx, -2
cmp ecx, 03Eh
db 077h,05Fh ; ja 0x42cc83
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x42cca8]
dd offset loc_42cca8
db 0FFh,024h,08Dh,0A0h,0CCh,042h,00h ; jmp dword ptr [ecx*4 + 0x42cca0]
loc_42cc32:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_42cc3f
lea esi, [eax + 4]
loc_42cc3f:
lea edx, [esp + 010h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [esi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fild dword ptr [esp + 020h]
fcompp
fnstsw ax
test ah, 1
je short loc_42cc95
loc_42cc83:
test edi, edi
db 0Fh,085h,065h,0FFh,0FFh,0FFh ; jne 0x42cbf0
loc_42cc8b:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0Ch
ret
loc_42cc95:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0Ch
ret
db 090h
loc_42cca0:
dd offset loc_42cc32
db 083h,0CCh,042h,00h
loc_42cca8:
db 00h,00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,00h,01h,00h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h
db 01h,00h,01h,01h,01h,01h,00h,01h,01h,00h,00h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,00h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
