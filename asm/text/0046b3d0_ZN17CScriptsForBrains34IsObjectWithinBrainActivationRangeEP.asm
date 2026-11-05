.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CScriptsForBrains34IsObjectWithinBrainActivationRangeEP7CObjectRK7CVector
public loc_46b3f7
public loc_46b3fa
public loc_46b450
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains34IsObjectWithinBrainActivationRangeEP7CObjectRK7CVector:
mov edx, dword ptr [esp + 4]
movsx eax, word ptr [edx + 0168h]
lea eax, [eax + eax*4]
lea ecx, [ecx + eax*4]
mov al, byte ptr [ecx + 2]
sub esp, 0Ch
cmp al, 1
jne short loc_46b450
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_46b3f7
add eax, 030h
jmp short loc_46b3fa
loc_46b3f7:
lea eax, [edx + 4]
loc_46b3fa:
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax]
mov dword ptr [esp + 4], edx
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 8]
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
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_46b450
mov al, 1
add esp, 0Ch
ret 8
loc_46b450:
xor al, al
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
