.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _radToDeg:byte
extern unk_882ed4:byte
extern unk_882ee0:byte
public _RpUVAnimParamKeyFrameApply
.text segment byte public use32 'CODE'
_RpUVAnimParamKeyFrameApply:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 01Ch]
push esi
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], eax
mov ecx, dword ptr [edi + 014h]
xor eax, eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 010h], eax
mov edx, dword ptr [edi + 010h]
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], eax
mov ecx, dword ptr [edi + 018h]
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esi + 030h], ecx
mov edx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 034h], edx
mov dword ptr [esi + 038h], eax
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
push 2
push offset unk_882ed4
push esi
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
fld dword ptr [edi + 8]
fmul dword ptr ds:[_radToDeg]
add esp, 010h
lea eax, [esp + 8]
push 2
push ecx
fstp dword ptr [esp]
push eax
push esi
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
push 2
push offset unk_882ee0
push esi
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
add esp, 01Ch
pop edi
pop esi
add esp, 0Ch
ret
db 090h
.text ends
end
