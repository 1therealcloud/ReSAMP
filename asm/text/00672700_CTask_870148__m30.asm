.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_85A200__m30:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern __vt__CEventAcquaintancePedRespect:byte
extern _eh_handler_672700:near
extern _rand:near
extern dummy_4893E0:near
extern unk_858b14:byte
extern unk_858b40:byte
extern unk_86f848:byte
extern unk_870184:byte
public CTask_870148__m30
public loc_672750
public loc_672765
public loc_672770
public loc_672879
public loc_672883
public loc_672885
.text segment byte public use32 'CODE'
CTask_870148__m30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_672700
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push esi
push edi
mov edi, dword ptr [esp + 034h]
push edi
mov esi, ecx
call near ptr CTask_85A200__m30
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 038h]
jbe near ptr loc_672885
add eax, 07D0h
push ebx
mov dword ptr [esi + 038h], eax
mov ebx, dword ptr [edi + 047Ch]
push ebp
mov ecx, ebx
xor esi, esi
call near ptr dummy_4893E0
mov ebp, eax
nop
loc_672750:
mov eax, dword ptr [ebp + esi*4]
test eax, eax
je short loc_672765
cmp dword ptr [eax + 0598h], 6
je near ptr loc_672883
loc_672765:
inc esi
cmp esi, 010h
jl short loc_672750
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_672770:
mov esi, dword ptr [ebp + edi*4]
test esi, esi
je near ptr loc_672879
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_672879
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je near ptr loc_672879
mov ecx, dword ptr [esp + 03Ch]
cmp dword ptr [eax + 0A8h], ecx
je near ptr loc_672879
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_870184]
call near ptr __ftol2
mov ecx, dword ptr [esi + 058Ch]
mov edx, dword ptr [ecx + 0384h]
cmp dword ptr [edx + 0D8h], eax
jbe near ptr loc_672879
fld dword ptr [ecx + 04Ch]
fmul dword ptr ds:[unk_858b40]
fld dword ptr [ecx + 048h]
fmul dword ptr ds:[unk_858b40]
fld dword ptr [ecx + 044h]
fmul dword ptr ds:[unk_858b40]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_86f848]
fnstsw ax
test ah, 5
jp short loc_672879
mov eax, dword ptr [esp + 03Ch]
push esi
push eax
call near ptr _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_
add esp, 8
test al, al
je short loc_672879
push esi
lea ecx, [esp + 018h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset __vt__CEventAcquaintancePedRespect
mov dword ptr [esp + 014h], esi
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [ebx + 068h]
mov dword ptr [esp + 03Ch], 0
mov word ptr [esp + 02Ah], 051Dh
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 014h]
mov dword ptr [esp + 034h], 0FFFFFFFFh
mov dword ptr [esp + 014h], esi
call near ptr _ZN21CEventAcquaintancePedD2Ev
loc_672879:
inc edi
cmp edi, 010h
jl near ptr loc_672770
loc_672883:
pop ebp
pop ebx
loc_672885:
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
