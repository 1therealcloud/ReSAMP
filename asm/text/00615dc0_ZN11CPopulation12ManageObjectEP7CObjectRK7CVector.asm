.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_BEACHBALL:byte
extern MI_BEACHTOWEL01:byte
extern MI_BEACHTOWEL04:byte
extern MI_ROADBLOCKFUCKEDCAR1:byte
extern MI_ROADBLOCKFUCKEDCAR2:byte
extern MI_ROADWORKBARRIER1:byte
extern MI_SAMSITE:byte
extern MI_SAMSITE2:byte
extern _ZN11CPopulation20ConvertToDummyObjectEP7CObject:near
extern _ZN11CPopulation21FindDummyDistForModelEi:near
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CEntity9IsVisibleEv:near
extern _ZN7CObject12CanBeDeletedEv:near
extern unk_858a14:byte
extern unk_858bb0:byte
extern unk_858fe8:byte
extern unk_858ff4:byte
extern unk_859a98:byte
extern unk_85f070:byte
extern unk_86d288:byte
public _ZN11CPopulation12ManageObjectEP7CObjectRK7CVector
public loc_615de1
public loc_615de4
public loc_615ea3
public loc_615ea5
public loc_615eb9
public loc_615ede
public loc_615f26
public loc_615f2c
public loc_615f40
public loc_615f4d
public loc_615f63
public loc_615f66
public loc_615f94
public loc_615f9c
public loc_615fbe
public loc_615fc4
public loc_615fee
.text segment byte public use32 'CODE'
_ZN11CPopulation12ManageObjectEP7CObjectRK7CVector:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr _ZN7CObject12CanBeDeletedEv
test al, al
je near ptr loc_615fee
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_615de1
add eax, 030h
jmp short loc_615de4
loc_615de1:
lea eax, [esi + 4]
loc_615de4:
mov ecx, dword ptr [esp + 010h]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
mov al, byte ptr [esi + 013Ch]
cmp al, 3
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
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
jne near ptr loc_615f4d
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[MI_ROADWORKBARRIER1]
cmp eax, ecx
je near ptr loc_615f40
movzx edx, word ptr ds:[MI_ROADBLOCKFUCKEDCAR1]
cmp eax, edx
je near ptr loc_615f40
movzx ecx, word ptr ds:[MI_ROADBLOCKFUCKEDCAR2]
cmp eax, ecx
je near ptr loc_615f40
movzx edx, word ptr ds:[MI_BEACHBALL]
cmp eax, edx
je near ptr loc_615f40
movzx ecx, word ptr ds:[MI_BEACHTOWEL01]
cmp eax, ecx
jb short loc_615eb9
movzx edx, word ptr ds:[MI_BEACHTOWEL04]
cmp eax, edx
ja short loc_615eb9
fcom dword ptr ds:[unk_86d288]
fnstsw ax
test ah, 041h
je short loc_615ea3
fcomp dword ptr ds:[unk_85f070]
fnstsw ax
test ah, 041h
jne near ptr loc_615fee
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
jne near ptr loc_615fee
jmp short loc_615ea5
loc_615ea3:
fstp st(0)
loc_615ea5:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
pop esi
pop ecx
ret
loc_615eb9:
fcom dword ptr ds:[unk_858ff4]
fnstsw ax
test ah, 041h
je short loc_615ea3
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 041h
jne short loc_615ede
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_615ea5
loc_615ede:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 0150h]
ja short loc_615ea5
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_615fee
cmp byte ptr [eax], 2
jne near ptr loc_615fee
test dword ptr [esi + 0140h], 0400000h
je near ptr loc_615fee
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
add esp, 4
test eax, eax
je short loc_615f2c
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
loc_615f26:
jne near ptr loc_615fee
loc_615f2c:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
pop esi
pop ecx
ret
loc_615f40:
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 041h
jmp short loc_615f26
loc_615f4d:
mov eax, dword ptr [esi + 0170h]
test eax, eax
je short loc_615f94
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_615f63
lea eax, [edx + 030h]
jmp short loc_615f66
loc_615f63:
add eax, 4
loc_615f66:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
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
fstp dword ptr [esp + 4]
jmp short loc_615f9c
loc_615f94:
mov dword ptr [esp + 4], 047C35000h
loc_615f9c:
movsx ecx, word ptr [esi + 022h]
movzx eax, word ptr ds:[MI_SAMSITE]
cmp ecx, eax
je short loc_615fbe
movzx edx, word ptr ds:[MI_SAMSITE2]
cmp ecx, edx
je short loc_615fbe
fld dword ptr ds:[unk_858a14]
jmp short loc_615fc4
loc_615fbe:
fld dword ptr ds:[unk_859a98]
loc_615fc4:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_615fee
push ecx
call near ptr _ZN11CPopulation21FindDummyDistForModelEi
fcomp dword ptr [esp + 8]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_615fee
push esi
call near ptr _ZN11CPopulation20ConvertToDummyObjectEP7CObject
add esp, 4
loc_615fee:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
