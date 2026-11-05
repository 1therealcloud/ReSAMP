.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtQuatRotate:near
extern _Z14RwMatrixCreatev:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _radToDeg:byte
extern fZero:byte
extern sub_5fda60:near
extern sub_5fdb60:near
extern unk_8d22e4:byte
extern unk_8d232c:byte
public sub_5fdc00
public loc_5fdcb3
public loc_5fdcca
public loc_5fdcd4
public loc_5fdcdd
public loc_5fdd3b
public loc_5fdd45
.text segment byte public use32 'CODE'
sub_5fdc00:
sub esp, 010h
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp]
fld dword ptr [eax + 0558h]
push esi
fld dword ptr [esp + 020h]
push edi
fsub st(0), st(1)
push ecx
mov byte ptr [esp + 017h], 1
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN8CGeneral16LimitRadianAngleEf
mov ecx, dword ptr [ebp + 01Ch]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [ebp]
and ecx, 0FFFFFFFEh
or ecx, 2
mov dword ptr [ebp + 01Ch], ecx
mov eax, dword ptr [edx + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 04C8h]
mov esi, eax
mov eax, dword ptr [edx + 014h]
push eax
push esi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov edi, eax
call near ptr _Z14RwMatrixCreatev
push esi
mov ebx, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
mov esi, eax
add esi, edi
mov ecx, 010h
mov edi, ebx
push ebx
rep movsd
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 018h
fld dword ptr [esp + 030h]
lea edi, [ebp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_5fdcb3
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
push ecx
push offset unk_8d22e4
push edx
push eax
push edi
mov ecx, ebp
call near ptr sub_5fdb60
jmp short loc_5fdcca
loc_5fdcb3:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
push offset unk_8d22e4
push ecx
push edx
push edi
mov ecx, ebp
call near ptr sub_5fda60
loc_5fdcca:
test eax, eax
jne short loc_5fdcd4
mov byte ptr [esp + 013h], al
jmp short loc_5fdcdd
loc_5fdcd4:
cmp eax, 2
jne short loc_5fdcdd
or dword ptr [ebp + 01Ch], 1
loc_5fdcdd:
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
push eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
fld dword ptr [eax + 0A4h]
fchs
add eax, 080h
fld dword ptr [eax + 020h]
fchs
mov edx, dword ptr [ebp]
fpatan
fsub dword ptr [edx + 0558h]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
mov al, byte ptr [esp + 038h]
fchs
add esp, 0Ch
fld st(0)
test al, al
mov dword ptr [esp + 014h], 0
je short loc_5fdd3b
fcos
fstp dword ptr [esp + 018h]
fsin
jmp short loc_5fdd45
loc_5fdd3b:
fsin
fchs
fstp dword ptr [esp + 018h]
fcos
loc_5fdd45:
mov ecx, dword ptr [ebp]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 048Ch]
mov esi, dword ptr [edx + 010h]
push 2
fmul dword ptr ds:[_radToDeg]
push ecx
lea eax, [esp + 01Ch]
fstp dword ptr [esp]
push eax
push esi
call near ptr _RtQuatRotate
fld dword ptr [edi]
fmul dword ptr ds:[_radToDeg]
add esp, 010h
push 2
push ecx
fstp dword ptr [esp]
push offset unk_8d232c
push esi
call near ptr _RtQuatRotate
mov ebp, dword ptr [ebp]
mov eax, dword ptr [ebp + 0470h]
add esp, 010h
pop edi
or eax, 04000h
pop esi
mov dword ptr [ebp + 0470h], eax
mov al, byte ptr [esp + 0Bh]
pop ebp
pop ebx
add esp, 010h
ret 010h
.text ends
end
