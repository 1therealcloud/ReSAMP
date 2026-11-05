.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10_rwInvSqrtf:near
extern _Z32RwMatrixRotateOneMinusCosineSineP11RwMatrixTagPK5RwV3dff15RwOpCombineType:near
extern fOne:byte
extern unk_8595ec:byte
public _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
.text segment byte public use32 'CODE'
_Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:
sub esp, 0Ch
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8595ec]
push esi
mov esi, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld dword ptr [esi + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
push eax
call near ptr _Z10_rwInvSqrtf
fld st(0)
fmul dword ptr [esi]
mov ecx, dword ptr [esp + 024h]
add esp, 4
lea edx, [esp + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 4]
fmul st(0), st(1)
push ecx
sub esp, 8
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 8]
fmul st(0), st(1)
mov esi, dword ptr [esp + 020h]
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 028h]
fsin
fstp dword ptr [esp + 4]
fld dword ptr [esp + 028h]
fcos
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
push edx
push esi
call near ptr _Z32RwMatrixRotateOneMinusCosineSineP11RwMatrixTagPK5RwV3dff15RwOpCombineType
add esp, 014h
mov eax, esi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
