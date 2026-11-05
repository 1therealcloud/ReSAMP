.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtQuatRotate:near
extern _radToDeg:byte
extern unk_8d2338:byte
extern unk_8d2344:byte
public _ZN18CTaskSimpleJetPack17ApplyRollAndPitchEP4CPed
public loc_67b7de
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack17ApplyRollAndPitchEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 046Ch], 1
push edi
mov edi, ecx
jne near ptr loc_67b7de
mov eax, dword ptr [esi + 046Ch]
shr eax, 1
test al, 1
jne near ptr loc_67b7de
fld dword ptr [edi + 018h]
mov ecx, dword ptr [esi + 04A4h]
fmul dword ptr ds:[_radToDeg]
push ebx
mov ebx, dword ptr [ecx + 010h]
push 2
push ecx
fstp dword ptr [esp]
push offset unk_8d2344
push ebx
call near ptr _RtQuatRotate
fld dword ptr [edi + 01Ch]
fmul dword ptr ds:[_radToDeg]
add esp, 010h
push 2
push ecx
fstp dword ptr [esp]
push offset unk_8d2338
push ebx
call near ptr _RtQuatRotate
fld dword ptr [edi + 018h]
fmul dword ptr ds:[_radToDeg]
mov edx, dword ptr [esi + 04A8h]
mov ebx, dword ptr [edx + 010h]
add esp, 010h
push 2
push ecx
fstp dword ptr [esp]
push offset unk_8d2344
push ebx
call near ptr _RtQuatRotate
fld dword ptr [edi + 01Ch]
fmul dword ptr ds:[_radToDeg]
add esp, 010h
push 2
push ecx
fstp dword ptr [esp]
push offset unk_8d2338
push ebx
call near ptr _RtQuatRotate
mov eax, dword ptr [esi + 0470h]
add esp, 010h
or eax, 04000h
mov dword ptr [esi + 0470h], eax
pop ebx
loc_67b7de:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
