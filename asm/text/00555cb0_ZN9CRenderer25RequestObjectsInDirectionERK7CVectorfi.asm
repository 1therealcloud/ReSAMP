.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _ZN9CRenderer23RequestObjectsInFrustumEP11RwMatrixTagi:near
extern _radToDeg:byte
extern unk_85a994:byte
public _ZN9CRenderer25RequestObjectsInDirectionERK7CVectorfi
.text segment byte public use32 'CODE'
_ZN9CRenderer25RequestObjectsInDirectionERK7CVectorfi:
sub esp, 058h
mov ecx, dword ptr [esp + 024h]
push 0
or ecx, 020003h
push 042B40000h
lea eax, [esp + 8]
mov dword ptr [esp + 02Ch], ecx
push eax
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 03F800000h
mov dword ptr [esp + 050h], 03F800000h
mov dword ptr [esp + 03Ch], 03F800000h
mov dword ptr [esp + 028h], 03F800000h
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 060h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 058h], 0
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
fld dword ptr [esp + 070h]
fmul dword ptr ds:[_radToDeg]
add esp, 010h
push 2
push ecx
fadd dword ptr ds:[unk_85a994]
lea edx, [esp + 014h]
lea eax, [esp + 020h]
fstp dword ptr [esp]
push edx
push eax
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov ecx, dword ptr [esp + 06Ch]
push 2
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
lea eax, [esp + 034h]
push 020h
push eax
call near ptr _ZN9CRenderer23RequestObjectsInFrustumEP11RwMatrixTagi
add esp, 07Ch
ret
.text ends
end
