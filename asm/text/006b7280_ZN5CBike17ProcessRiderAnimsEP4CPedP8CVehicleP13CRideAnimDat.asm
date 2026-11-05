.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _CEvent_85B2E0__destructor:near
extern _RtQuatRotate:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN4CPed18GetBikeRidingSkillEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern __CIpow:near
extern _eh_handler_6b7280:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_4afcf0:near
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858cc8:byte
extern unk_858f40:byte
extern unk_858fcc:byte
extern unk_859028:byte
extern unk_859ef8:byte
extern unk_86c680:byte
extern unk_871334:byte
extern unk_871338:byte
extern unk_87133c:byte
extern unk_871340:byte
extern unk_871344:byte
extern unk_871348:byte
extern unk_87134c:byte
extern unk_871350:byte
extern unk_871354:byte
extern unk_871358:byte
extern unk_87135c:byte
extern unk_8d232c:byte
extern unk_8d2338:byte
public _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas
public loc_6b72e6
public loc_6b72fb
public loc_6b736f
public loc_6b73d0
public loc_6b7403
public loc_6b740a
public loc_6b7536
public loc_6b754d
public loc_6b759f
public loc_6b75c1
public loc_6b75f6
public loc_6b7642
public loc_6b7726
public loc_6b7742
public loc_6b779e
public loc_6b77bd
public loc_6b77e6
public loc_6b7806
public loc_6b7821
public loc_6b7852
public loc_6b7860
public loc_6b788d
public loc_6b7899
public loc_6b78c6
public loc_6b78d2
public loc_6b78fe
public loc_6b7919
public loc_6b7932
public loc_6b7a0a
public loc_6b7a3d
public loc_6b7a9c
public loc_6b7ac4
public loc_6b7b14
public loc_6b7b83
public loc_6b7b90
public loc_6b7bba
public loc_6b7c12
public loc_6b7c16
public loc_6b7c5a
public loc_6b7c64
public loc_6b7c7d
public loc_6b7c7f
public loc_6b7cb0
public loc_6b7cb7
public loc_6b7cf1
public loc_6b7d38
public loc_6b7d44
public loc_6b7d50
public loc_6b7d8c
public loc_6b7daa
public loc_6b7de2
public loc_6b7e0a
public loc_6b7e28
public loc_6b7e46
public loc_6b7e7e
public loc_6b7ea6
public loc_6b7f6b
.text segment byte public use32 'CODE'
_ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas:
push -1
push offset _eh_handler_6b7280
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0110h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0130h]
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
mov esi, dword ptr [esp + 0134h]
mov bl, al
mov eax, dword ptr [esi + 0590h]
xor ebp, ebp
cmp eax, 9
mov byte ptr [esp + 013h], bl
mov dword ptr [esp + 038h], ebp
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 03Ch], ebp
jne short loc_6b72e6
movzx ax, byte ptr [esi + 0804h]
mov dword ptr [esp + 038h], esi
mov word ptr [esp + 03Ch], ax
jmp short loc_6b72fb
loc_6b72e6:
cmp eax, ebp
jne short loc_6b72fb
movzx cx, byte ptr [esi + 0960h]
mov dword ptr [esp + 01Ch], esi
mov word ptr [esp + 03Ch], cx
loc_6b72fb:
mov edx, dword ptr [edi + 018h]
push 0C4h
push edx
mov dword ptr [esp + 028h], 03F800000h
mov dword ptr [esp + 020h], 0
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [edi + 018h]
push 0C5h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [edi + 018h]
push 0C3h
push ecx
mov dword ptr [esp + 040h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 018h
test bl, bl
mov dword ptr [esp + 014h], eax
je short loc_6b736f
mov edx, dword ptr [edi + 018h]
push 0C7h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [edi + 018h]
push 0C6h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 010h
mov dword ptr [esp + 04Ch], eax
loc_6b736f:
mov ecx, dword ptr [edi + 018h]
push 0C8h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [edi + 018h]
mov ebx, eax
push 0CAh
push edx
mov dword ptr [esp + 03Ch], ebx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 010h
cmp ecx, ebp
mov dword ptr [esp + 034h], ecx
jne short loc_6b73d0
mov eax, dword ptr [edi + 018h]
push 0CBh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
cmp ecx, ebp
mov dword ptr [esp + 034h], ecx
jne short loc_6b73d0
mov ecx, dword ptr [edi + 018h]
push 0CCh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
mov dword ptr [esp + 034h], ecx
loc_6b73d0:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
lea ebp, [esi + 044h]
fld dword ptr [ebp + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [ebp]
fmul dword ptr [eax + 010h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 0Ah
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
jne short loc_6b740a
test ebx, ebx
jne short loc_6b7403
test ecx, ecx
je short loc_6b740a
loc_6b7403:
mov byte ptr [esi + 07B5h], 0
loc_6b740a:
mov ecx, edi
call near ptr _ZN4CPed18GetBikeRidingSkillEv
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_871348]
fld dword ptr [esi + 058h]
fld dword ptr [esi + 054h]
fld dword ptr [esi + 050h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp near ptr loc_6b754d
push 0
push 1
push 0
push 0
push 2
push 036h
push 0
push 0
lea edx, [esp + 080h]
push edx
push ebp
push esi
lea ecx, [esp + 0D4h]
mov dword ptr [esp + 08Ch], 0
mov dword ptr [esp + 090h], 0
mov dword ptr [esp + 094h], 03F800000h
call near ptr sub_4afcf0
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 0ACh]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0130h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi + 0464h]
test eax, eax
je short loc_6b7536
cmp eax, edi
je short loc_6b7536
push 0
push 0
push 0
push 0
push 2
push 036h
push 0
push 0
lea edx, [esp + 060h]
push edx
push ebp
push esi
lea ecx, [esp + 098h]
mov dword ptr [esp + 06Ch], 0
mov dword ptr [esp + 070h], 0
mov dword ptr [esp + 074h], 03F800000h
call near ptr sub_4afcf0
mov eax, dword ptr [esi + 0464h]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 070h]
push ecx
lea ecx, [eax + 068h]
mov byte ptr [esp + 0130h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 06Ch]
mov byte ptr [esp + 0128h], 0
call near ptr _CEvent_85B2E0__destructor
loc_6b7536:
lea ecx, [esp + 0A8h]
mov dword ptr [esp + 0128h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
loc_6b754d:
mov eax, dword ptr [esp + 034h]
test eax, eax
mov ebx, dword ptr [esp + 0138h]
jne short loc_6b75c1
fld dword ptr [esp + 024h]
fabs
fcomp dword ptr ds:[unk_871334]
fnstsw ax
test ah, 5
jp short loc_6b75c1
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je short loc_6b759f
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6b7821
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_6b7821
loc_6b759f:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edi + 018h]
push 040000000h
push 0C3h
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esp + 014h], eax
jmp near ptr loc_6b7821
loc_6b75c1:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_6b77e6
mov ecx, edi
call near ptr _ZN4CPed18GetBikeRidingSkillEv
fadd dword ptr ds:[fOne]
cmp dword ptr [esi + 0594h], 2
fmul dword ptr ds:[unk_859028]
jne short loc_6b75f6
fld st(0)
faddp st(1), st(0)
loc_6b75f6:
mov ecx, dword ptr [esi + 0384h]
fmul dword ptr [ecx + 08Ch]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7742
cmp word ptr [esp + 03Ch], 0
jg short loc_6b7642
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp near ptr loc_6b7742
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, dword ptr [esi + 03Ch]
cmp edx, 064h
jae near ptr loc_6b7742
loc_6b7642:
push 0
push 1
push 0
push 0
push 2
push 036h
push 0
push 0
lea eax, [esp + 060h]
push eax
push ebp
push esi
lea ecx, [esp + 0110h]
mov dword ptr [esp + 06Ch], 0
mov dword ptr [esp + 070h], 0
mov dword ptr [esp + 074h], 03F800000h
call near ptr sub_4afcf0
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 0E8h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0130h], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi + 0464h]
test eax, eax
je short loc_6b7726
cmp eax, edi
je short loc_6b7726
push 0
push 0
push 0
push 0
push 2
push 036h
push 0
push 0
lea edx, [esp + 074h]
push edx
push ebp
push esi
lea ecx, [esp + 098h]
mov dword ptr [esp + 080h], 0
mov dword ptr [esp + 084h], 0
mov dword ptr [esp + 088h], 03F800000h
call near ptr sub_4afcf0
mov eax, dword ptr [esi + 0464h]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 070h]
push ecx
lea ecx, [eax + 068h]
mov byte ptr [esp + 0130h], 3
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 06Ch]
mov byte ptr [esp + 0128h], 2
call near ptr _CEvent_85B2E0__destructor
loc_6b7726:
lea ecx, [esp + 0E4h]
mov dword ptr [esp + 0128h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
jmp near ptr loc_6b7821
loc_6b7742:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b77bd
fld dword ptr [esp + 024h]
fld dword ptr [ecx + 08Ch]
fmul qword ptr ds:[unk_86c680]
fcompp
fnstsw ax
test ah, 5
jp short loc_6b77bd
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je short loc_6b779e
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6b7821
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_6b7821
loc_6b779e:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edi + 018h]
push 040800000h
push 0C8h
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esp + 02Ch], eax
jmp short loc_6b7821
loc_6b77bd:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6b77e6
fld dword ptr [esp + 024h]
fld dword ptr [ecx + 08Ch]
fmul qword ptr ds:[unk_86c680]
fcompp
fnstsw ax
test ah, 041h
jne short loc_6b77e6
mov dword ptr [esp + 018h], 0BF800000h
loc_6b77e6:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
mov edx, 0C0800000h
je short loc_6b7806
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6b7806
mov dword ptr [ecx + 01Ch], edx
loc_6b7806:
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je short loc_6b7821
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6b7821
mov dword ptr [ecx + 01Ch], edx
loc_6b7821:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_6b7860
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr [eax + 01Ch]
fadd dword ptr [eax + 018h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b7852
fstp st(0)
fld dword ptr ds:[fOne]
loc_6b7852:
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
loc_6b7860:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_6b7899
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr [eax + 01Ch]
fadd dword ptr [eax + 018h]
fld dword ptr [esp + 020h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b788d
fstp st(0)
fld dword ptr [esp + 020h]
loc_6b788d:
fld dword ptr [esp + 020h]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
loc_6b7899:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_6b78d2
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr [eax + 01Ch]
fadd dword ptr [eax + 018h]
fld dword ptr [esp + 020h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b78c6
fstp st(0)
fld dword ptr [esp + 020h]
loc_6b78c6:
fld dword ptr [esp + 020h]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
loc_6b78d2:
fld dword ptr [ebx + 8]
mov ecx, dword ptr [esp + 013Ch]
fdiv dword ptr [ecx + 018h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 044h
jp short loc_6b78fe
mov dword ptr [esp + 014h], 0
jmp short loc_6b7932
loc_6b78fe:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6b7919
mov dword ptr [esp + 014h], 03F800000h
jmp short loc_6b7932
loc_6b7919:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_6b7932
mov dword ptr [esp + 014h], 0BF800000h
loc_6b7932:
fld dword ptr ds:[unk_871350]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
mov al, byte ptr [esp + 013h]
test al, al
fsub st(0), st(1)
fmul dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr [ebx + 014h]
faddp st(1), st(0)
fstp dword ptr [ebx + 014h]
je near ptr loc_6b7c64
mov eax, dword ptr [esi + 0464h]
test eax, eax
jne near ptr loc_6b7c64
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7c7f
mov ebp, dword ptr [esp + 038h]
test ebp, ebp
mov edx, dword ptr [ebx + 010h]
mov dword ptr [esp + 018h], edx
je near ptr loc_6b7b14
mov al, byte ptr [ebp + 0614h]
fld dword ptr [ebp + 0730h]
fcomp dword ptr ds:[fZero]
and al, 07Fh
mov byte ptr [ebp + 0614h], al
mov cl, al
fnstsw ax
test ah, 041h
jp short loc_6b7a3d
fld dword ptr [ebp + 0734h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b7a3d
mov edx, dword ptr [ebp + 014h]
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b7a3d
fld dword ptr [ebp + 0738h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b7a0a
fld dword ptr [ebp + 073Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_6b7a3d
loc_6b7a0a:
mov eax, dword ptr [esp + 013Ch]
fld dword ptr [eax + 02Ch]
fsub dword ptr [edx + 018h]
fld dword ptr [eax + 02Ch]
fmul dword ptr ds:[unk_858b8c]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_6b7b90
or cl, 080h
mov byte ptr [ebp + 0614h], cl
jmp near ptr loc_6b7b90
loc_6b7a3d:
fld dword ptr [ebp + 0738h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b7ac4
fld dword ptr [ebp + 073Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b7ac4
mov edx, dword ptr [ebp + 014h]
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b7ac4
fld dword ptr [ebp + 0730h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b7a9c
fld dword ptr [ebp + 0734h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b7ac4
loc_6b7a9c:
mov eax, dword ptr [esp + 013Ch]
fld dword ptr [eax + 030h]
fsub dword ptr [edx + 018h]
fld dword ptr [eax + 030h]
fmul dword ptr ds:[unk_858cc8]
fcompp
fnstsw ax
test ah, 5
jp short loc_6b7ac4
or cl, 080h
mov byte ptr [ebp + 0614h], cl
loc_6b7ac4:
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7bba
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7bba
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_87133c]
fnstsw ax
test ah, 041h
je near ptr loc_6b7c16
mov edx, dword ptr ds:[unk_87133c]
mov dword ptr [esp + 018h], edx
jmp near ptr loc_6b7c16
loc_6b7b14:
mov edx, dword ptr [esp + 01Ch]
test edx, edx
je short loc_6b7ac4
fld dword ptr [edx + 07F4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b7ac4
fld dword ptr [edx + 07F8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b7ac4
mov ecx, dword ptr [edx + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7ac4
fld dword ptr [edx + 07FCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b7b83
fld dword ptr [edx + 0800h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7ac4
loc_6b7b83:
mov eax, dword ptr [esp + 013Ch]
fld dword ptr [eax + 02Ch]
fsub dword ptr [ecx + 018h]
loc_6b7b90:
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 5
jp near ptr loc_6b7ac4
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_871344]
fnstsw ax
test ah, 041h
je short loc_6b7c16
mov ecx, dword ptr ds:[unk_871344]
jmp short loc_6b7c12
loc_6b7bba:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6b7c16
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b7c16
mov eax, dword ptr [esi + 0384h]
fld dword ptr [eax + 088h]
fmul dword ptr ds:[unk_858c24]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_6b7c16
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_871340]
fnstsw ax
test ah, 5
jnp short loc_6b7c16
mov ecx, dword ptr ds:[unk_871340]
loc_6b7c12:
mov dword ptr [esp + 018h], ecx
loc_6b7c16:
fld dword ptr [esp + 014h]
fabs
fcom dword ptr ds:[unk_871358]
fnstsw ax
test ah, 041h
jne short loc_6b7c7d
fsub dword ptr ds:[unk_871358]
fld dword ptr ds:[unk_871354]
fsub dword ptr ds:[unk_871358]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6b7c5a
fstp st(0)
fld dword ptr ds:[fZero]
loc_6b7c5a:
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jmp short loc_6b7c7f
loc_6b7c64:
mov eax, dword ptr [esp + 038h]
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_6b7c7f
and byte ptr [eax + 0614h], 07Fh
jmp short loc_6b7c7f
loc_6b7c7d:
fstp st(0)
loc_6b7c7f:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6b7cb0
fld dword ptr ds:[unk_87134c]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [esp + 018h]
fxch st(1)
fmul dword ptr [ebx + 018h]
faddp st(1), st(0)
fstp dword ptr [ebx + 018h]
jmp short loc_6b7cb7
loc_6b7cb0:
mov dword ptr [ebx + 018h], 0
loc_6b7cb7:
fld dword ptr [ebx + 014h]
fabs
fcomp dword ptr ds:[unk_871354]
fnstsw ax
test ah, 041h
je short loc_6b7d44
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6b7d44
fld dword ptr [ebx + 018h]
fabs
fcomp dword ptr ds:[unk_871354]
fnstsw ax
test ah, 041h
jne short loc_6b7cf1
fld dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
jmp short loc_6b7d50
loc_6b7cf1:
mov edx, dword ptr [ebx + 014h]
fld dword ptr [ebx + 018h]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[unk_87135c]
fnstsw ax
test ah, 041h
jne short loc_6b7d38
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fmul dword ptr [esp + 01Ch]
fabs
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 014h]
fabs
jmp short loc_6b7d50
loc_6b7d38:
fstp st(0)
fabs
fld dword ptr [esp + 014h]
fabs
jmp short loc_6b7d50
loc_6b7d44:
fld dword ptr ds:[fZero]
fld dword ptr ds:[fOne]
loc_6b7d50:
mov al, byte ptr [esp + 013h]
fxch st(1)
test al, al
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
je near ptr loc_6b7e0a
mov ebp, dword ptr [esp + 050h]
test ebp, ebp
jne short loc_6b7d8c
mov eax, dword ptr [ebx]
mov ecx, dword ptr [edi + 018h]
push 0C7h
push eax
push ecx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov ebp, eax
loc_6b7d8c:
mov esi, dword ptr [esp + 04Ch]
test esi, esi
jne short loc_6b7daa
mov edx, dword ptr [ebx]
mov eax, dword ptr [edi + 018h]
push 0C6h
push edx
push eax
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov esi, eax
loc_6b7daa:
fld dword ptr [ebx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6b7de2
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ebp + 014h]
mov dword ptr [ebp + 018h], ecx
fld dword ptr [edx + 010h]
fmul dword ptr [ebx + 018h]
push ecx
mov ecx, ebp
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
and byte ptr [ebp + 02Eh], 0FEh
mov dword ptr [esi + 018h], 0
jmp short loc_6b7e0a
loc_6b7de2:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 018h], eax
fld dword ptr [ecx + 010h]
fmul dword ptr [ebx + 018h]
push ecx
mov ecx, esi
fchs
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
and byte ptr [esi + 02Eh], 0FEh
mov dword ptr [ebp + 018h], 0
loc_6b7e0a:
mov ebp, dword ptr [esp + 030h]
test ebp, ebp
jne short loc_6b7e28
mov edx, dword ptr [ebx]
mov eax, dword ptr [edi + 018h]
push 0C4h
push edx
push eax
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov ebp, eax
loc_6b7e28:
mov esi, dword ptr [esp + 028h]
test esi, esi
jne short loc_6b7e46
mov ecx, dword ptr [ebx]
mov edx, dword ptr [edi + 018h]
push 0C5h
push ecx
push edx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov esi, eax
loc_6b7e46:
fld dword ptr [ebx + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6b7e7e
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 018h], eax
fld dword ptr [ecx + 010h]
fmul dword ptr [ebx + 014h]
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
and byte ptr [esi + 02Eh], 0FEh
mov dword ptr [ebp + 018h], 0
jmp short loc_6b7ea6
loc_6b7e7e:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp + 018h], edx
fld dword ptr [eax + 010h]
fmul dword ptr [ebx + 014h]
push ecx
mov ecx, ebp
fchs
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
and byte ptr [ebp + 02Eh], 0FEh
mov dword ptr [esi + 018h], 0
loc_6b7ea6:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne near ptr loc_6b7f6b
fld dword ptr ds:[unk_871338]
mov ecx, dword ptr [edi + 0490h]
fmul dword ptr [esp + 024h]
mov esi, dword ptr [ecx + 010h]
fst dword ptr [esp + 030h]
fchs
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
push 2
push ecx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 024h]
fmul st(0), st(1)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp]
push offset unk_8d232c
push esi
fstp st(0)
call near ptr _RtQuatRotate
fld dword ptr ds:[unk_871338]
add esp, 010h
fmul dword ptr [esp + 024h]
fst dword ptr [esp + 030h]
fchs
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
push 2
push ecx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 024h]
fmul st(0), st(1)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp]
push offset unk_8d2338
push esi
fstp st(0)
call near ptr _RtQuatRotate
mov eax, dword ptr [edi + 0470h]
add esp, 010h
or eax, 04000h
mov dword ptr [edi + 0470h], eax
loc_6b7f6b:
mov ecx, dword ptr [esp + 0120h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 011Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
