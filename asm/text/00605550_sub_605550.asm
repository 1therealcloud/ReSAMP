.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK9CPhysical16GetLightingTotalEv:near
extern fMinusOne:byte
extern fZero:byte
extern unk_858cb0:byte
extern unk_859ef8:byte
extern unk_8d2380:byte
extern unk_8d2384:byte
extern unk_8d2388:byte
public sub_605550
public loc_605582
public loc_605588
public loc_60558d
public loc_60559b
public loc_60559e
public loc_6055aa
public loc_6055ad
public loc_60563c
.text segment byte public use32 'CODE'
sub_605550:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
mov esi, ecx
jne short loc_605582
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_605582
mov ecx, edi
call near ptr _ZNK9CPhysical16GetLightingTotalEv
fcom dword ptr ds:[unk_8d2380]
fnstsw ax
test ah, 041h
jne short loc_60558d
fstp st(0)
loc_605582:
fld dword ptr ds:[unk_8d2380]
loc_605588:
pop edi
pop esi
ret 8
loc_60558d:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_60559b
add ecx, 030h
jmp short loc_60559e
loc_60559b:
lea ecx, [eax + 4]
loc_60559e:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6055aa
add eax, 030h
jmp short loc_6055ad
loc_6055aa:
lea eax, [edi + 4]
loc_6055ad:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fsub dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 0Ch]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fdiv dword ptr ds:[unk_8d2384]
fmul dword ptr ds:[unk_8d2380]
fmul dword ptr ds:[unk_8d2380]
fsubp st(1), st(0)
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
je short loc_605588
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fdiv dword ptr ds:[unk_8d2388]
fmul dword ptr ds:[unk_8d2380]
fmul dword ptr ds:[unk_8d2380]
fsubp st(1), st(0)
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_60563c
fmul dword ptr ds:[fMinusOne]
pop edi
pop esi
ret 8
loc_60563c:
pop edi
fstp st(0)
fld dword ptr ds:[fZero]
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
