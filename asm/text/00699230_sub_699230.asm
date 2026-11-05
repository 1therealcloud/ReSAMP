.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern unk_858ca4:byte
public sub_699230
public loc_6992a6
.text segment byte public use32 'CODE'
sub_699230:
sub esp, 018h
push esi
push edi
lea eax, [esp + 8]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov edi, dword ptr [esp + 02Ch]
add esp, 8
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
mov esi, eax
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [eax]
fsub dword ptr [esi]
movsx edx, word ptr [edi + 022h]
fld dword ptr [eax + 4]
pop edi
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esi + 8]
mov ecx, dword ptr [eax + 014h]
fld st(0)
fmul st(0), st(1)
pop esi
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
fld dword ptr [ecx + 024h]
fadd dword ptr ds:[unk_858ca4]
fcompp
fnstsw ax
test ah, 041h
jne short loc_6992a6
mov al, 1
add esp, 018h
ret
loc_6992a6:
xor al, al
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
