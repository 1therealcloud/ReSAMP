.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public _ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf
public loc_565472
public loc_565493
public loc_56549f
public loc_5654a2
public loc_5654ce
public loc_5654e6
public loc_5654f5
public loc_5654f7
public loc_565503
.text segment byte public use32 'CODE'
_ZN6CWorld33FindNearestObjectOfTypeSectorListEiR8CPtrListRK7CVectorfbPP7CEntityPf:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax]
test edx, edx
je near ptr loc_565503
push ebx
mov ebx, dword ptr [esp + 01Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 02Ch]
loc_565472:
mov ecx, dword ptr [edx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ecx + 02Ch], ax
mov edx, dword ptr [edx + 4]
je short loc_5654f7
mov word ptr [ecx + 02Ch], ax
movsx eax, word ptr [ecx + 022h]
cmp eax, ebp
je short loc_565493
test ebp, ebp
jge short loc_5654f7
loc_565493:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_56549f
add eax, 030h
jmp short loc_5654a2
loc_56549f:
lea eax, [ecx + 4]
loc_5654a2:
fld dword ptr [esi]
fsub dword ptr [eax]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5654ce
fstp st(0)
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
jmp short loc_5654e6
loc_5654ce:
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
loc_5654e6:
fcom dword ptr [edi]
fnstsw ax
test ah, 5
jp short loc_5654f5
fstp dword ptr [edi]
mov dword ptr [ebx], ecx
jmp short loc_5654f7
loc_5654f5:
fstp st(0)
loc_5654f7:
test edx, edx
jne near ptr loc_565472
pop edi
pop esi
pop ebp
pop ebx
loc_565503:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
