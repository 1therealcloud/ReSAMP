.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleScratchHead@@QAE@XZ:near
extern CTaskComplexMoveSeekEntity__ctor:near
extern CTask_8709A8__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68d910:near
extern fOne:byte
extern unk_859e30:byte
extern unk_859e34:byte
public _ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed
public loc_68d98b
public loc_68d9cd
public loc_68da42
public loc_68da52
public loc_68da54
public loc_68da66
.text segment byte public use32 'CODE'
_ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_68d910
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 038Bh
jg near ptr loc_68da42
je near ptr loc_68d9cd
cmp ecx, 0CBh
je short loc_68d98b
cmp ecx, 01A5h
jne near ptr loc_68da54
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_68da52
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_68d98b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je near ptr loc_68da52
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_68d9cd:
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_68da52
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx + 058Ch]
movsx ecx, word ptr [edx + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 014h]
push 1
push 1
fld dword ptr [ecx + 024h]
mov ecx, dword ptr ds:[unk_859e34]
fadd dword ptr ds:[fOne]
push ecx
mov ecx, dword ptr ds:[unk_859e30]
push ecx
push ecx
mov ecx, eax
fstp dword ptr [esp]
push 03E8h
push 0C350h
push edx
call near ptr CTaskComplexMoveSeekEntity__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_68da42:
cmp ecx, 044Dh
je short loc_68da66
cmp ecx, 0516h
jne short loc_68da54
loc_68da52:
xor eax, eax
loc_68da54:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_68da66:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_68da52
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_68da52
mov edx, dword ptr [esi + 014h]
push edx
mov ecx, eax
call near ptr CTask_8709A8__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
