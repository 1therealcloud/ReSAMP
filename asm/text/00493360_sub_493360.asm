.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a94d68:byte
public sub_493360
public loc_4933f6
public loc_4933fa
public loc_493411
public loc_493418
.text segment byte public use32 'CODE'
sub_493360:
mov eax, dword ptr [esp + 4]
push 2
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
test eax, eax
jl near ptr loc_493418
imul eax, eax, 07Ch
add eax, offset unk_a94d68
mov ecx, eax
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
fld dword ptr [ecx + 014h]
fsub dword ptr [esp + 8]
fld dword ptr [ecx + 018h]
fsub dword ptr [esp + 0Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 014h]
fsub dword ptr [esp + 014h]
fld dword ptr [ecx + 018h]
mov dword ptr [ecx + 028h], edx
fsub dword ptr [esp + 018h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 02Ch], eax
mov eax, dword ptr [esp + 014h]
fld st(0)
mov dword ptr [ecx + 030h], edx
mov edx, dword ptr [esp + 018h]
fmul st(0), st(1)
fld st(2)
mov dword ptr [ecx + 034h], eax
mov eax, dword ptr [esp + 01Ch]
fmul st(0), st(3)
mov dword ptr [ecx + 03Ch], eax
faddp st(1), st(0)
fxch st(1)
mov dword ptr [ecx + 038h], edx
fxch st(3)
fcompp
fnstsw ax
fstp st(1)
test ah, 041h
fstp st(0)
jp short loc_4933f6
mov byte ptr [ecx + 3], 081h
jmp short loc_4933fa
loc_4933f6:
mov byte ptr [ecx + 3], 082h
loc_4933fa:
mov edx, dword ptr [esp + 020h]
push esi
lea esi, [ecx + 048h]
mov dword ptr [ecx + 040h], edx
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_493411
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_493411:
mov dword ptr [esi], 0
pop esi
loc_493418:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
