.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Scale_1:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical13ApplyFrictionEfR9CColPoint:near
extern __CIpow:near
extern fZero:byte
extern unk_863b5c:byte
extern unk_863b68:byte
extern unk_863c1c:byte
extern unk_8cd7ec:byte
extern unk_8cd7f0:byte
extern unk_8cd7f4:byte
public _ZN9CPhysical13ApplyFrictionEv
public loc_548410
public loc_548413
public loc_5484ae
public loc_5485cc
.text segment byte public use32 'CODE'
_ZN9CPhysical13ApplyFrictionEv:
sub esp, 044h
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 040h]
test al, al
push edi
jns near ptr loc_5484ae
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fld dword ptr [edx + 024h]
fld dword ptr ds:[fZero]
fmul st(0), st(1)
fst dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
je short loc_548410
add eax, 030h
jmp short loc_548413
loc_548410:
lea eax, [esi + 4]
loc_548413:
fld dword ptr [eax]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
fsub st(0), st(1)
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
fstp st(0)
mov dword ptr [esp + 034h], eax
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 028h], ecx
fmul dword ptr ds:[unk_863b5c]
lea eax, [esp + 024h]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
push eax
mov dword ptr [esp + 030h], edx
push ecx
mov dword ptr [esp + 01Ch], 03F800000h
fstp dword ptr [esp]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 040h], ecx
mov ecx, esi
mov dword ptr [esp + 044h], edx
call near ptr _ZN9CPhysical13ApplyFrictionEfR9CColPoint
fld dword ptr ds:[unk_863b68]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
loc_5484ae:
fld dword ptr [esi + 05Ch]
lea edi, [esi + 044h]
fadd dword ptr [edi]
lea ebx, [esi + 050h]
mov dword ptr [esp + 0Ch], 0
mov ecx, dword ptr [esp + 0Ch]
fstp dword ptr [edi]
mov dword ptr [esp + 010h], 0
fld dword ptr [esi + 060h]
mov edx, dword ptr [esp + 010h]
fadd dword ptr [edi + 4]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 0Ch], 0
fstp dword ptr [edi + 4]
mov dword ptr [esp + 010h], 0
fld dword ptr [esi + 064h]
mov dword ptr [esp + 014h], 0
fadd dword ptr [edi + 8]
fstp dword ptr [edi + 8]
fld dword ptr [esi + 068h]
fadd dword ptr [ebx]
fstp dword ptr [ebx]
fld dword ptr [esi + 06Ch]
fadd dword ptr [ebx + 4]
fstp dword ptr [ebx + 4]
fld dword ptr [esi + 070h]
fadd dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
mov dword ptr [esi + 05Ch], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 060h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 068h], ecx
mov dword ptr [esi + 064h], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 06Ch], edx
mov dword ptr [esi + 070h], eax
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 7
cmp cl, 2
jne short loc_5485cc
cmp dword ptr [esi + 0590h], 9
jne short loc_5485cc
mov ecx, dword ptr [esi + 040h]
test ecx, ecx
js short loc_5485cc
and al, 0F8h
cmp al, 020h
jne short loc_5485cc
mov edx, dword ptr [esi + 014h]
fld dword ptr [edx + 028h]
fabs
fcomp dword ptr ds:[unk_863c1c]
fnstsw ax
test ah, 5
jp short loc_5485cc
mov ecx, edi
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_8cd7f4]
fmul dword ptr ds:[unk_8cd7f4]
fcompp
fnstsw ax
test ah, 041h
jne short loc_5485cc
mov ecx, ebx
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_8cd7f0]
fmul dword ptr ds:[unk_8cd7f0]
fcompp
fnstsw ax
test ah, 041h
jne short loc_5485cc
fld dword ptr ds:[unk_8cd7ec]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
push ecx
fstp dword ptr [esp]
mov ecx, edi
call near ptr CVector__Scale_1
loc_5485cc:
pop edi
pop esi
pop ebx
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
