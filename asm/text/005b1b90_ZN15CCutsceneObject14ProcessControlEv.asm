.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z25GetAnimHierarchyFromClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical14ProcessControlEv:near
extern _eh_handler_5b1b90:near
extern fOne:byte
extern unk_858628:byte
extern unk_858c58:byte
public _ZN15CCutsceneObject14ProcessControlEv
public loc_5b1be4
public loc_5b1c75
public loc_5b1cc0
public loc_5b1cf6
public loc_5b1d15
public loc_5b1dc6
.text segment byte public use32 'CODE'
_ZN15CCutsceneObject14ProcessControlEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5b1b90
push eax
mov dword ptr fs:[0], esp
sub esp, 054h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 017Ch]
push edi
xor edi, edi
cmp eax, edi
je short loc_5b1be4
cmp dword ptr [esi + 0180h], edi
je short loc_5b1be4
mov eax, dword ptr [esi + 01Ch]
mov ecx, eax
shr ecx, 6
test cl, 1
jne short loc_5b1be4
or eax, 040h
pop edi
mov dword ptr [esi + 01Ch], eax
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret
loc_5b1be4:
mov ecx, esi
call near ptr _ZN9CPhysical14ProcessControlEv
mov eax, dword ptr [esi + 017Ch]
cmp eax, edi
je near ptr loc_5b1cc0
mov ecx, dword ptr [esi + 0180h]
cmp ecx, edi
je short loc_5b1c75
call near ptr _ZN7CEntity13UpdateRpHAnimEv
mov edx, dword ptr [esi + 0180h]
mov eax, dword ptr [edx + 018h]
push eax
call near ptr _Z25GetAnimHierarchyFromClumpP7RpClump
add esp, 4
push edi
push eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov ecx, dword ptr [esi + 017Ch]
shl ecx, 6
add eax, ecx
add esp, 4
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 068h], edi
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, dword ptr [esi + 01Ch]
and eax, 0FFFFFFBFh
pop edi
mov dword ptr [esi + 01Ch], eax
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret
loc_5b1c75:
push edi
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esi + 014h]
lea eax, [esp + 014h]
push eax
mov dword ptr [esp + 068h], 1
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret
loc_5b1cc0:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_5b1cf6
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esi + 048h]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[unk_858628]
jmp short loc_5b1d15
loc_5b1cf6:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fmul dword ptr [esi + 04Ch]
loc_5b1d15:
fstp dword ptr [esi + 04Ch]
mov eax, dword ptr [esi + 040h]
test ah, 020h
jne near ptr loc_5b1dc6
test al, 020h
jne near ptr loc_5b1dc6
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
pop edi
fmul dword ptr [esi + 044h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fadd dword ptr [esi + 0190h]
fstp dword ptr [esi + 0190h]
fadd dword ptr [esi + 0194h]
fstp dword ptr [esi + 0194h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 0198h]
fstp dword ptr [esi + 0198h]
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 0190h]
fadd dword ptr [esi + 0184h]
fld dword ptr [esi + 0194h]
fadd dword ptr [esi + 0188h]
fld dword ptr [esi + 0198h]
fadd dword ptr [esi + 018Ch]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fstp dword ptr [ecx + 030h]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 0Ch]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 038h], ecx
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret
loc_5b1dc6:
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [esi + 04Ch], edi
mov dword ptr [esi + 048h], edi
mov dword ptr [esi + 044h], edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 060h
ret
.text ends
end
