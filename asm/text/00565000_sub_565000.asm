.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
public sub_565000
public loc_565020
public loc_565070
public loc_565086
public loc_5650c0
public loc_5650c3
public loc_5650ce
.text segment byte public use32 'CODE'
sub_565000:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
push ebp
mov ebp, dword ptr [eax]
test ebp, ebp
je near ptr loc_5650ce
push ebx
mov ebx, dword ptr [esp + 028h]
push esi
push edi
mov edi, dword ptr [esp + 024h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_565020:
mov esi, dword ptr [ebp]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov ebp, dword ptr [ebp + 4]
je near ptr loc_5650c3
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
mov word ptr [esi + 02Ch], ax
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
fsub dword ptr [eax + 8]
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_565070
fstp st(0)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
jmp short loc_565086
loc_565070:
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
loc_565086:
movsx edx, word ptr [esi + 022h]
fstp st(0)
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
fld dword ptr [ecx + 024h]
fadd dword ptr [esp + 028h]
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_5650c3
mov ax, word ptr [ebx]
cmp ax, word ptr [esp + 034h]
jge short loc_5650c3
mov ecx, dword ptr [esp + 038h]
test ecx, ecx
je short loc_5650c0
movsx edx, ax
mov dword ptr [ecx + edx*4], esi
loc_5650c0:
inc word ptr [ebx]
loc_5650c3:
test ebp, ebp
jne near ptr loc_565020
pop edi
pop esi
pop ebx
loc_5650ce:
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
