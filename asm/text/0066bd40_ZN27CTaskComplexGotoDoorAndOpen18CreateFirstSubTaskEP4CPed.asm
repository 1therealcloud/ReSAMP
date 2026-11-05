.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19GetEventGlobalGroupv:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CEventAreaCodesC2EP4CPed:near
extern _ZN15CEventAreaCodesD2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_66bd40:near
extern fZero:byte
extern unk_8d2ee0:byte
extern unk_8d2ee4:byte
extern unk_8d2ee8:byte
public _ZN27CTaskComplexGotoDoorAndOpen18CreateFirstSubTaskEP4CPed
public loc_66bd84
public loc_66bdd4
public loc_66bdd7
public loc_66be28
public loc_66be2b
public loc_66be6a
public loc_66be6c
public loc_66bf2f
public loc_66bf89
public loc_66bfd1
public loc_66bffd
public loc_66c02b
public loc_66c02d
public loc_66c041
public loc_66c06e
public loc_66c0a4
public loc_66c0a6
public loc_66c0b7
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpen18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_66bd40
push eax
mov dword ptr fs:[0], esp
sub esp, 034h
push esi
push edi
mov edi, dword ptr [esp + 04Ch]
mov esi, ecx
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_66bd84
push 0
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 8
mov al, byte ptr [esi + 034h]
add esp, 4
or al, 8
mov byte ptr [esi + 034h], al
loc_66bd84:
push edi
lea ecx, [esp + 030h]
call near ptr _ZN15CEventAreaCodesC2EP4CPed
lea eax, [esp + 02Ch]
push 0
push eax
mov dword ptr [esp + 04Ch], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], 03E8h
mov byte ptr [esi + 030h], 1
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je near ptr loc_66c041
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_66bdd4
add eax, 030h
jmp short loc_66bdd7
loc_66bdd4:
lea eax, [ecx + 4]
loc_66bdd7:
mov edx, dword ptr [eax]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esp + 0Ch], edx
mov edx, eax
push ebp
mov ebp, dword ptr [edx]
mov dword ptr [esp + 024h], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
add eax, 010h
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [eax]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [esp + 028h], ebp
mov dword ptr [esp + 01Ch], edx
je short loc_66be28
add eax, 030h
jmp short loc_66be2b
loc_66be28:
lea eax, [edi + 4]
loc_66be2b:
fld dword ptr [esp + 014h]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax]
fld dword ptr [esp + 01Ch]
fmul st(0), st(2)
fld dword ptr [esp + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_66be6a
mov al, 1
jmp short loc_66be6c
loc_66be6a:
xor al, al
loc_66be6c:
test al, al
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_8d2ee0]
lea ebp, [esi + 010h]
fld dword ptr [esp + 028h]
mov edx, ebp
fmul dword ptr ds:[unk_8d2ee0]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_8d2ee0]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_8d2ee4]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8d2ee4]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2ee4]
fstp dword ptr [esp + 024h]
fld st(1)
je short loc_66bf2f
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 050h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_8d2ee8]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8d2ee8]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2ee8]
fstp dword ptr [esp + 024h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 050h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 0Ch]
jmp short loc_66bf89
loc_66bf2f:
fsubrp st(1), st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 050h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_8d2ee8]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8d2ee8]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2ee8]
fstp dword ptr [esp + 024h]
fsubp st(1), st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 050h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 024h]
loc_66bf89:
mov dword ptr [edx], eax
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], eax
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 024h]
lea edx, [esi + 01Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], eax
test byte ptr [ecx + 040h], 8
je short loc_66bfd1
or byte ptr [esi + 034h], 4
and dword ptr [ecx + 040h], 0FFFFFFF7h
mov esi, dword ptr [esi + 0Ch]
and dword ptr [esi + 040h], 0FFFFFFFBh
loc_66bfd1:
mov ecx, dword ptr [edi + 018h]
push 2
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_66bffd
mov edx, dword ptr [edi + 04D4h]
mov eax, dword ptr [edi + 018h]
push 0447A0000h
push 0
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_66bffd:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
test eax, eax
mov byte ptr [esp + 048h], 1
je short loc_66c02b
push 0
push 0
push 03EB33333h
push ebp
push 4
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov esi, eax
jmp short loc_66c02d
loc_66c02b:
xor esi, esi
loc_66c02d:
lea ecx, [esp + 030h]
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN15CEventAreaCodesD2Ev
pop ebp
jmp short loc_66c0b7
loc_66c041:
mov al, byte ptr [esi + 034h]
test al, 1
je short loc_66c06e
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 044h], 0FFFFFFFFh
call near ptr _ZN15CEventAreaCodesD2Ev
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 034h]
mov dword ptr fs:[0], ecx
add esp, 040h
ret 4
loc_66c06e:
or al, 2
push 030h
mov byte ptr [esi + 034h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov byte ptr [esp + 044h], 2
je short loc_66c0a4
push 0
push 0
push 03F000000h
add esi, 01Ch
push esi
push 4
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov esi, eax
jmp short loc_66c0a6
loc_66c0a4:
xor esi, esi
loc_66c0a6:
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 044h], 0FFFFFFFFh
call near ptr _ZN15CEventAreaCodesD2Ev
loc_66c0b7:
mov ecx, dword ptr [esp + 03Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 040h
ret 4
db 090h,090h,090h,090h
.text ends
end
