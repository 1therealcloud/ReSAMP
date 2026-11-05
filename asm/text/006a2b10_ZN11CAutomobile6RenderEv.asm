.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14GetFirstObjectP7RwFrame:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN8CVehicle15DoHeadLightBeamEiR7CMatrixh:near
extern _ZN8CVehicle6RenderEv:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_96914b:byte
public _ZN11CAutomobile6RenderEv
public loc_6a2bfb
public loc_6a2c22
public loc_6a2c29
public loc_6a2ca1
public loc_6a2ccd
public loc_6a2dbe
public loc_6a2e42
public loc_6a2e88
public loc_6a2edf
public loc_6a2ef7
.text segment byte public use32 'CODE'
_ZN11CAutomobile6RenderEv:
sub esp, 074h
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
mov esi, ecx
push edi
lea ecx, [esp + 8]
add eax, 0BB8h
push ecx
mov dword ptr [esi + 04D0h], eax
mov edx, dword ptr ds:[_RwEngineInstance]
push 01Eh
mov dword ptr [esp + 010h], 1
call dword ptr [edx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 01Eh
call dword ptr [eax + 020h]
mov al, byte ptr ds:[unk_96914b]
add esp, 010h
test al, al
je near ptr loc_6a2c22
mov ecx, dword ptr [esi + 0658h]
push ecx
call near ptr _Z14GetFirstObjectP7RwFrame
mov edx, dword ptr [esi + 0658h]
push edx
mov edi, eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
mov eax, dword ptr [esi + 0664h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov ecx, dword ptr [esi + 0664h]
push ecx
mov edi, eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
mov edx, dword ptr [esi + 0650h]
push edx
call near ptr _Z14GetFirstObjectP7RwFrame
mov edi, eax
mov eax, dword ptr [esi + 0650h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
mov ecx, dword ptr [esi + 065Ch]
push ecx
call near ptr _Z14GetFirstObjectP7RwFrame
mov edx, dword ptr [esi + 065Ch]
push edx
mov edi, eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
mov eax, dword ptr [esi + 0654h]
add esp, 030h
test eax, eax
je short loc_6a2bfb
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov edi, eax
mov eax, dword ptr [esi + 0654h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
add esp, 0Ch
loc_6a2bfb:
mov eax, dword ptr [esi + 0660h]
test eax, eax
je short loc_6a2c29
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov ecx, dword ptr [esi + 0660h]
push ecx
mov edi, eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
add esp, 0Ch
jmp short loc_6a2c29
loc_6a2c22:
mov ecx, esi
call near ptr _ZN8CVehicle6RenderEv
loc_6a2c29:
cmp word ptr [esi + 022h], 01B0h
jne near ptr loc_6a2e88
push ebx
push ebp
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 02Ch]
mov eax, dword ptr [esi + 0618h]
mov ecx, dword ptr [esi + 061Ch]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esi + 0624h]
mov dword ptr [esp + 064h], eax
mov eax, dword ptr [esi + 0628h]
mov dword ptr [esp + 068h], ecx
mov ecx, dword ptr [esi + 0630h]
mov dword ptr [esp + 06Ch], edx
mov edx, dword ptr [esi + 0634h]
mov dword ptr [esp + 070h], eax
mov eax, dword ptr [esi + 063Ch]
mov dword ptr [esp + 074h], ecx
mov ecx, dword ptr [esi + 0640h]
mov dword ptr [esp + 078h], edx
mov dword ptr [esp + 07Ch], eax
mov dword ptr [esp + 080h], ecx
mov edi, 080h
lea ebp, [esp + 064h]
loc_6a2ca1:
fld dword ptr [esi + 0888h]
fsub dword ptr [esi + 0878h]
fdiv dword ptr [esi + 0888h]
fsubr dword ptr [ebp]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6a2ccd
fstp st(0)
fld dword ptr ds:[fZero]
loc_6a2ccd:
fld dword ptr ds:[fOne]
mov edx, dword ptr [esp + 014h]
fsub st(0), st(1)
mov eax, dword ptr [edx + 010h]
add eax, edi
cmp edi, 0100h
fld st(0)
fmul dword ptr [eax]
push 2
fstp dword ptr [esp + 040h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 044h]
fmul dword ptr [eax + 8]
fld st(1)
fmul dword ptr [eax + 010h]
fld st(2)
fmul dword ptr [eax + 014h]
fxch st(3)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 054h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 054h]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fld dword ptr [esp + 01Ch]
jge near ptr loc_6a2dbe
mov eax, dword ptr [esi + 0664h]
mov ecx, dword ptr [eax + 040h]
mov edx, dword ptr [eax + 044h]
mov dword ptr [esp + 028h], ecx
fsub dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 048h]
mov dword ptr [esp + 02Ch], edx
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 030h], ecx
fld dword ptr [esp + 020h]
lea edx, [esp + 01Ch]
fsub dword ptr [esp + 02Ch]
push edx
add eax, 010h
push eax
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 02Ch]
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
mov eax, dword ptr [esi + 0664h]
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [esi + 0664h]
push ecx
call near ptr _Z14GetFirstObjectP7RwFrame
mov edx, dword ptr [esi + 0664h]
push edx
mov ebx, eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [ebx + 048h]
mov ecx, dword ptr [esi + 0664h]
push 2
lea eax, [esp + 038h]
push eax
add ecx, 010h
push ecx
jmp near ptr loc_6a2e42
loc_6a2dbe:
mov eax, dword ptr [esi + 0658h]
mov edx, dword ptr [eax + 040h]
mov ecx, dword ptr [eax + 044h]
mov dword ptr [esp + 034h], edx
fsub dword ptr [esp + 034h]
mov edx, dword ptr [eax + 048h]
mov dword ptr [esp + 038h], ecx
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 03Ch], edx
fld dword ptr [esp + 020h]
lea ecx, [esp + 01Ch]
fsub dword ptr [esp + 038h]
push ecx
add eax, 010h
push eax
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 02Ch]
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
mov edx, dword ptr [esi + 0658h]
push edx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov eax, dword ptr [esi + 0658h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov ecx, dword ptr [esi + 0658h]
push ecx
mov ebx, eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [ebx + 048h]
mov eax, dword ptr [esi + 0658h]
push 2
lea edx, [esp + 038h]
push edx
add eax, 010h
push eax
loc_6a2e42:
fld dword ptr [esp + 040h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 048h]
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
add edi, 020h
add esp, 028h
add ebp, 4
cmp edi, 0180h
jl near ptr loc_6a2ca1
pop ebp
pop ebx
loc_6a2e88:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 01Eh
call dword ptr [edx + 020h]
mov ax, word ptr [esi + 022h]
add esp, 8
cmp ax, 01B9h
je short loc_6a2ef7
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
je short loc_6a2ef7
cmp ax, 01B0h
je short loc_6a2ef7
mov al, byte ptr [esi + 042Ch]
test al, al
js short loc_6a2ef7
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
je short loc_6a2ef7
test byte ptr [esi + 0584h], 1
je short loc_6a2edf
mov eax, dword ptr [esi + 014h]
push 1
push eax
push 0
mov ecx, esi
call near ptr _ZN8CVehicle15DoHeadLightBeamEiR7CMatrixh
loc_6a2edf:
test byte ptr [esi + 0584h], 2
je short loc_6a2ef7
mov ecx, dword ptr [esi + 014h]
push 0
push ecx
push 0
mov ecx, esi
call near ptr _ZN8CVehicle15DoHeadLightBeamEiR7CMatrixh
loc_6a2ef7:
pop edi
pop esi
add esp, 074h
ret
db 090h,090h,090h
.text ends
end
