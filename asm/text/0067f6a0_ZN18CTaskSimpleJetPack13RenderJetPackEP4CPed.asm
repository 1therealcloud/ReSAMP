.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z13RpClumpRenderP7RpClump:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc:near
extern _ZN18CTaskSimpleJetPack15DoJetPackEffectEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _radToDeg:byte
extern _twoPi:byte
extern aJetball1:byte
extern aJetball2:byte
extern fZero:byte
extern translation:byte
extern unk_858c54:byte
extern unk_858cb4:byte
extern unk_85991c:byte
extern unk_859ce8:byte
extern unk_87063c:byte
extern unk_8d232c:byte
extern unk_8d2338:byte
extern unk_8d2f74:byte
extern unk_8d2f80:byte
extern unk_8d2f84:byte
extern unk_8d2f88:byte
public _ZN18CTaskSimpleJetPack13RenderJetPackEP4CPed
public loc_67f739
public loc_67f753
public loc_67f76d
public loc_67f78a
public loc_67f7ec
public loc_67f808
public loc_67f80c
public loc_67f843
public loc_67f895
public loc_67f8b1
public loc_67f8b5
public loc_67f8ec
public loc_67f921
public loc_67f949
public loc_67f94d
public loc_67f978
public loc_67f999
public loc_67f9c1
public loc_67f9c5
public loc_67f9f0
public loc_67fa11
public loc_67fa20
public loc_67fa44
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack13RenderJetPackEP4CPed:
sub esp, 01Ch
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 040h]
push esi
xor esi, esi
cmp eax, esi
je near ptr loc_67fa11
mov al, byte ptr [ebp + 8]
test al, al
jne near ptr loc_67fa11
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 018h]
push ebx
push edi
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
push eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov edx, dword ptr [ebp + 040h]
mov ebx, dword ptr [edx + 4]
push 1
add eax, 0C0h
mov dword ptr [esp + 028h], ebx
add ebx, 010h
mov esi, eax
push offset translation
mov ecx, 010h
mov edi, ebx
push ebx
rep movsd
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
push 1
push 042B40000h
push offset unk_8d2f74
push ebx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov eax, dword ptr [esp + 054h]
fld dword ptr [eax + 055Ch]
add esp, 024h
fld dword ptr [ebp + 03Ch]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_67f739
fsub dword ptr ds:[_twoPi]
jmp short loc_67f753
loc_67f739:
fld dword ptr [ebp + 03Ch]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_67f753
fadd dword ptr ds:[_twoPi]
loc_67f753:
fsub dword ptr [ebp + 03Ch]
fcom dword ptr ds:[unk_8d2f88]
fnstsw ax
test ah, 041h
jne short loc_67f76d
fstp st(0)
fld dword ptr ds:[unk_8d2f88]
jmp short loc_67f78a
loc_67f76d:
fld dword ptr ds:[unk_8d2f88]
fchs
fstp dword ptr [esp + 018h]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_67f78a
fstp st(0)
fld dword ptr [esp + 018h]
loc_67f78a:
fmul dword ptr ds:[_radToDeg]
mov ecx, dword ptr [ebp + 040h]
push offset aJetball1
push ecx
fmul dword ptr ds:[unk_8d2f84]
fstp dword ptr [esp + 020h]
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
add esp, 8
test eax, eax
je near ptr loc_67f843
lea edi, [eax + 010h]
lea esi, [edi + 030h]
mov edx, esi
mov ebx, dword ptr [edx]
mov eax, dword ptr [edx + 4]
mov ecx, dword ptr [edx + 8]
mov dword ptr [esp + 024h], eax
mov al, byte ptr [ebp + 0Dh]
test al, al
mov dword ptr [esp + 028h], ecx
je near ptr loc_67f921
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test edx, edx
jge short loc_67f7ec
fadd dword ptr ds:[unk_858c54]
loc_67f7ec:
fdiv dword ptr ds:[unk_8d2f80]
fld st(0)
fsin
fmul dword ptr ds:[unk_858cb4]
fstp dword ptr [esp + 010h]
fcos
fmul dword ptr ds:[unk_858cb4]
loc_67f808:
fstp dword ptr [esp + 014h]
loc_67f80c:
mov eax, dword ptr [esp + 010h]
push 0
push eax
push offset unk_8d232c
push edi
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov ecx, dword ptr [esp + 024h]
push 1
push ecx
push offset unk_8d2338
push edi
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], edx
add esp, 020h
mov dword ptr [esi + 8], eax
loc_67f843:
mov ecx, dword ptr [ebp + 040h]
push offset aJetball2
push ecx
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
add esp, 8
test eax, eax
je near ptr loc_67f8ec
lea edi, [eax + 010h]
lea esi, [edi + 030h]
mov edx, esi
mov ebx, dword ptr [edx]
mov eax, dword ptr [edx + 4]
mov ecx, dword ptr [edx + 8]
mov dword ptr [esp + 024h], eax
mov al, byte ptr [ebp + 0Dh]
test al, al
mov dword ptr [esp + 028h], ecx
je near ptr loc_67f999
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test edx, edx
jge short loc_67f895
fadd dword ptr ds:[unk_858c54]
loc_67f895:
fdiv dword ptr ds:[unk_8d2f80]
fld st(0)
fsin
fmul dword ptr ds:[unk_87063c]
fstp dword ptr [esp + 010h]
fcos
fmul dword ptr ds:[unk_858cb4]
loc_67f8b1:
fstp dword ptr [esp + 014h]
loc_67f8b5:
mov eax, dword ptr [esp + 010h]
push 0
push eax
push offset unk_8d232c
push edi
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov ecx, dword ptr [esp + 024h]
push 1
push ecx
push offset unk_8d2338
push edi
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], edx
add esp, 020h
mov dword ptr [esi + 8], eax
loc_67f8ec:
mov ecx, dword ptr [esp + 01Ch]
push ecx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov edx, dword ptr [ebp + 040h]
push edx
call near ptr _Z13RpClumpRenderP7RpClump
mov esi, dword ptr [esp + 038h]
add esp, 8
push esi
mov ecx, ebp
call near ptr _ZN18CTaskSimpleJetPack15DoJetPackEffectEP4CPed
mov eax, dword ptr [esi + 0558h]
pop edi
pop ebx
pop esi
mov dword ptr [ebp + 03Ch], eax
pop ebp
add esp, 01Ch
ret 4
loc_67f921:
fld dword ptr [ebp + 014h]
fmul dword ptr ds:[_radToDeg]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_85991c]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_67f978
fld dword ptr ds:[unk_85991c]
loc_67f949:
fstp dword ptr [esp + 010h]
loc_67f94d:
fld dword ptr [ebp + 010h]
fmul dword ptr ds:[unk_858cb4]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne near ptr loc_67f808
fstp st(0)
mov dword ptr [esp + 014h], 0
jmp near ptr loc_67f80c
loc_67f978:
fld dword ptr [esp + 014h]
fld dword ptr ds:[unk_859ce8]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_67f949
fstp st(0)
mov dword ptr [esp + 010h], 0C2B40000h
jmp short loc_67f94d
loc_67f999:
fld dword ptr [ebp + 014h]
fmul dword ptr ds:[_radToDeg]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_85991c]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_67f9f0
fld dword ptr ds:[unk_85991c]
loc_67f9c1:
fstp dword ptr [esp + 010h]
loc_67f9c5:
fld dword ptr [ebp + 010h]
fmul dword ptr ds:[unk_858cb4]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 5
jp near ptr loc_67f8b1
fstp st(0)
mov dword ptr [esp + 014h], 0
jmp near ptr loc_67f8b5
loc_67f9f0:
fld dword ptr [esp + 018h]
fld dword ptr ds:[unk_859ce8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_67f9c1
fstp st(0)
mov dword ptr [esp + 010h], 0C2B40000h
jmp short loc_67f9c5
loc_67fa11:
mov ecx, dword ptr [ebp + 064h]
cmp ecx, esi
je short loc_67fa20
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [ebp + 064h], esi
loc_67fa20:
mov ecx, dword ptr [ebp + 068h]
cmp ecx, esi
je short loc_67fa44
call near ptr _ZN10FxSystem_c4KillEv
mov ecx, dword ptr [esp + 028h]
mov dword ptr [ebp + 068h], esi
mov edx, dword ptr [ecx + 0558h]
pop esi
mov dword ptr [ebp + 03Ch], edx
pop ebp
add esp, 01Ch
ret 4
loc_67fa44:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 0558h]
pop esi
mov dword ptr [ebp + 03Ch], ecx
pop ebp
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
