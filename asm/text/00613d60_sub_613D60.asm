.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CPlaceable__SetPosition:near
extern CTask_870724__constructor:near
extern CVector__Add:near
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation25PedCreationDistMultiplierEv:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:near
extern _ZN5CTasknwEj:near
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _eh_handler_613d60:near
extern fOne:byte
extern sub_5e04b0:near
extern sub_616860:near
extern unk_858f34:byte
extern unk_8631d0:byte
extern unk_86c850:byte
extern unk_c19708:byte
public _sub_613D60
public loc_613dd3
public loc_613dd6
public loc_613e11
public loc_613e97
public loc_613e9b
public loc_613fce
public loc_613fd0
public loc_61401e
public loc_614028
public loc_614054
public loc_614056
public loc_61409b
public loc_61409d
public loc_6140a3
public loc_6140d9
public loc_6140dc
public loc_614125
public loc_614147
public loc_614160
public loc_614164
public loc_6141b7
public loc_6141cb
public loc_6141f1
public loc_6141f3
public loc_6141f6
.text segment byte public use32 'CODE'
_sub_613D60:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_613d60
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 030h
cmp eax, 4
push edi
jne near ptr loc_6141f6
cmp dword ptr [esp + 04Ch], 5
jne near ptr loc_6141f6
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
jne near ptr loc_6141f6
push ebx
push ebp
push esi
push 03FC00000h
lea eax, [esp + 064h]
push eax
mov ecx, offset TheCamera
call near ptr CCamera__IsSphereVisible
or ebp, 0FFFFFFFFh
xor ebx, ebx
test al, al
je short loc_613e11
push ebp
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
cmp ecx, ebx
je short loc_613dd3
lea eax, [ecx + 030h]
jmp short loc_613dd6
loc_613dd3:
add eax, 4
loc_613dd6:
fld dword ptr [esp + 064h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 060h]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fstp dword ptr [esp + 018h]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86c850]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
je near ptr loc_6141f3
loc_613e11:
mov esi, dword ptr [esp + 054h]
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 024h]
push 1
push 1
push 1
push ebx
push ebp
mov edx, ecx
push edx
lea eax, [esp + 078h]
push eax
mov dword ptr [esp + 034h], ecx
call near ptr sub_616860
add esp, 01Ch
test al, al
je near ptr loc_6141f3
fld dword ptr [esp + 068h]
mov edx, dword ptr [esp + 064h]
fadd dword ptr ds:[fOne]
mov eax, dword ptr [esp + 060h]
push ebx
lea ecx, [esp + 054h]
push ecx
push ecx
fstp dword ptr [esp]
push edx
push eax
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fadd dword ptr ds:[fOne]
mov al, byte ptr [esp + 064h]
add esp, 014h
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_6141f1
fld dword ptr [esp + 068h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_613e97
mov ecx, dword ptr [esp + 068h]
fstp st(0)
mov dword ptr [esp + 014h], ecx
jmp short loc_613e9b
loc_613e97:
fstp dword ptr [esp + 014h]
loc_613e9b:
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [eax + 01Ch], ebx
je near ptr loc_6141f3
mov edx, dword ptr [esp + 060h]
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], edx
push 1
lea edx, [esp + 038h]
push edx
push esi
push 4
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], ecx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov esi, eax
add esp, 010h
cmp esi, ebx
je near ptr loc_6141f3
mov eax, dword ptr [esi + 018h]
push ebx
push eax
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
mov ecx, dword ptr [esp + 064h]
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 01Ch]
add esp, 8
cmp edx, ebx
je near ptr loc_6141f3
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 060h]
mov dword ptr [esp + 038h], edx
push 1
lea edx, [esp + 038h]
push edx
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esp + 01Ch]
push ecx
push 5
mov dword ptr [esp + 04Ch], eax
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov edi, eax
add esp, 010h
cmp edi, ebx
je near ptr loc_6141f3
mov ecx, edi
call near ptr sub_5e04b0
fstp dword ptr [esp + 014h]
mov ecx, esi
call near ptr sub_5e04b0
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 5
jnp near ptr loc_6141f3
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 5
jnp near ptr loc_6141f3
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[unk_8631d0]
fnstsw ax
test ah, 041h
je near ptr loc_6141f3
fld dword ptr [esp + 014h]
push 020h
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_614028
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 048h], ebx
je short loc_613fce
push 041200000h
push 1
push 1
push ebx
push edi
mov ecx, eax
call near ptr CTask_870724__constructor
jmp short loc_613fd0
loc_613fce:
xor eax, eax
loc_613fd0:
mov ecx, dword ptr [esi + 047Ch]
push ebx
push 3
push eax
add ecx, 4
mov dword ptr [esp + 054h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 048h], 1
je short loc_61401e
push 041200000h
push 1
push 1
push 1
push esi
mov ecx, eax
call near ptr CTask_870724__constructor
mov ecx, dword ptr [edi + 047Ch]
jmp near ptr loc_6140a3
loc_61401e:
mov ecx, dword ptr [edi + 047Ch]
xor eax, eax
jmp short loc_6140a3
loc_614028:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 048h], 2
je short loc_614054
push 041200000h
push 1
push 1
push ebx
push esi
mov ecx, eax
call near ptr CTask_870724__constructor
jmp short loc_614056
loc_614054:
xor eax, eax
loc_614056:
mov ecx, dword ptr [edi + 047Ch]
push ebx
push 3
push eax
add ecx, 4
mov dword ptr [esp + 054h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 048h], 3
je short loc_61409b
push 041200000h
push 1
push 1
push 1
push edi
mov ecx, eax
call near ptr CTask_870724__constructor
jmp short loc_61409d
loc_61409b:
xor eax, eax
loc_61409d:
mov ecx, dword ptr [esi + 047Ch]
loc_6140a3:
push ebx
push 3
add ecx, 4
push eax
mov dword ptr [esp + 054h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, offset unk_c19708
mov ecx, dword ptr [eax]
fld dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 03Ch], 0
je short loc_6140d9
add eax, 030h
jmp short loc_6140dc
loc_6140d9:
lea eax, [esi + 4]
loc_6140dc:
lea edx, [esp + 034h]
push edx
push eax
lea eax, [esp + 024h]
push eax
call near ptr CVector__Add
fld dword ptr [esp + 030h]
fadd dword ptr ds:[fOne]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
add esp, 0Ch
push ebx
lea ecx, [esp + 017h]
push ecx
push ecx
fstp dword ptr [esp]
push edx
push eax
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fadd dword ptr ds:[fOne]
mov al, byte ptr [esp + 027h]
add esp, 014h
db 03Ah,0C3h ; cmp al, bl
jne short loc_614147
fstp st(0)
loc_614125:
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
push edi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 8
pop esi
pop ebp
pop ebx
pop edi
mov ecx, dword ptr [esp + 030h]
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
loc_614147:
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_614160
mov ecx, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [esp + 018h], ecx
jmp short loc_614164
loc_614160:
fstp dword ptr [esp + 018h]
loc_614164:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push edx
push eax
push ecx
mov ecx, edi
call near ptr CPlaceable__SetPosition
mov eax, dword ptr [esp + 05Ch]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push 1
push 1
push 1
lea edx, [esp + 034h]
push edx
mov dword ptr [esp + 038h], ebx
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 040h], ebx
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 024h]
push 3
push ecx
lea eax, [esp + 034h]
fstp dword ptr [esp]
push eax
call near ptr sub_616860
add esp, 01Ch
xor ecx, ecx
loc_6141b7:
mov eax, dword ptr [esp + ecx*4 + 028h]
cmp eax, ebx
je short loc_6141cb
cmp eax, esi
je short loc_6141cb
cmp eax, edi
jne near ptr loc_614125
loc_6141cb:
inc ecx
cmp ecx, 3
jl short loc_6141b7
mov ecx, dword ptr [edi + 018h]
push ebx
push ecx
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 8
pop esi
pop ebp
pop ebx
pop edi
mov ecx, dword ptr [esp + 030h]
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
loc_6141f1:
fstp st(0)
loc_6141f3:
pop esi
pop ebp
pop ebx
loc_6141f6:
mov ecx, dword ptr [esp + 034h]
pop edi
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
