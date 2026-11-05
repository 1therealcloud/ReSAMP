.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
extern _RpMatFXMaterialSetUVTransformMatrices:near
extern _RpUVAnimLinearKeyFrameApply:near
extern _RpUVAnimParamKeyFrameApply:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _radToDeg:byte
extern unk_882ed4:byte
extern unk_882ee0:byte
public _RpMaterialUVAnimApplyUpdate
public loc_7cc135
public loc_7cc167
public loc_7cc17c
public loc_7cc1bb
public loc_7cc249
public loc_7cc318
public loc_7cc327
public loc_7cc34d
public loc_7cc351
public loc_7cc361
.text segment byte public use32 'CODE'
_RpMaterialUVAnimApplyUpdate:
sub esp, 068h
mov eax, dword ptr ds:[UVAnimOffset]
mov ecx, dword ptr [esp + 06Ch]
push ebx
push ebp
push esi
lea ebx, [eax + ecx*1]
push edi
xor edx, edx
mov dword ptr [esp + 018h], ebx
xor ecx, ecx
mov esi, 03F800000h
mov edi, 020003h
loc_7cc135:
mov eax, dword ptr [ebx + ecx*4]
cmp eax, edx
je short loc_7cc167
mov ebp, dword ptr [eax + 0Ch]
mov dword ptr [eax + 028h], esi
or ebp, edi
mov dword ptr [eax + 014h], esi
mov dword ptr [eax], esi
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 020h], edx
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 038h], edx
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 030h], edx
mov dword ptr [eax + 0Ch], ebp
loc_7cc167:
inc ecx
cmp ecx, 2
jb short loc_7cc135
lea eax, [ebx + 8]
mov dword ptr [esp + 020h], 8
mov dword ptr [esp + 014h], eax
loc_7cc17c:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [ecx]
cmp edi, edx
je near ptr loc_7cc361
mov eax, dword ptr [edi + 024h]
mov ecx, dword ptr [edi + 03Ch]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi]
mov dword ptr [esp + 024h], ecx
lea esi, [edi + 04Ch]
mov ebp, dword ptr [eax + 014h]
mov eax, dword ptr [edi + 02Ch]
add ebp, 020h
xor ecx, ecx
cmp eax, edx
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 01Ch], ecx
jle near ptr loc_7cc361
add esi, 014h
loc_7cc1bb:
mov eax, dword ptr [ebp + ecx*4]
cmp eax, 2
jae near ptr loc_7cc351
mov ebx, dword ptr [ebx + eax*4]
cmp ebx, edx
je near ptr loc_7cc34d
mov eax, dword ptr [esp + 024h]
cmp eax, offset _RpUVAnimLinearKeyFrameApply
jne short loc_7cc249
mov ecx, dword ptr [esi - 0Ch]
mov edx, dword ptr [esi - 8]
mov eax, dword ptr [esi - 4]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esi]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 04Ch], ecx
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esi + 8]
lea ecx, [esp + 038h]
mov dword ptr [esp + 040h], 0
push ecx
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 070h], eax
mov dword ptr [esp + 074h], 0
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
jmp near ptr loc_7cc327
loc_7cc249:
cmp eax, offset _RpUVAnimParamKeyFrameApply
jne near ptr loc_7cc318
mov ecx, dword ptr [esi - 4]
mov edx, dword ptr [esi - 8]
mov eax, dword ptr [esi]
mov dword ptr [esp + 04Ch], ecx
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 8]
lea ecx, [esp + 038h]
mov dword ptr [esp + 02Ch], 0
push ecx
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 03F800000h
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 070h], eax
mov dword ptr [esp + 074h], 0
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
push 2
lea edx, [esp + 040h]
push offset unk_882ed4
push edx
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
fld dword ptr [esi - 0Ch]
fmul dword ptr ds:[_radToDeg]
add esp, 010h
lea eax, [esp + 02Ch]
push 2
push ecx
lea ecx, [esp + 040h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
push 2
lea edx, [esp + 04Ch]
push offset unk_882ee0
push edx
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
add esp, 01Ch
jmp short loc_7cc327
loc_7cc318:
mov ecx, dword ptr [esp + 010h]
lea edx, [esp + 038h]
push ecx
push edx
call eax
add esp, 8
loc_7cc327:
lea eax, [esp + 038h]
push 1
push eax
push ebx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 028h]
add edx, eax
add esp, 0Ch
mov dword ptr [esp + 010h], edx
add esi, eax
xor edx, edx
loc_7cc34d:
mov ebx, dword ptr [esp + 018h]
loc_7cc351:
mov eax, dword ptr [edi + 02Ch]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 01Ch], ecx
jl near ptr loc_7cc1bb
loc_7cc361:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 020h]
add ecx, 4
dec eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 020h], eax
jne near ptr loc_7cc17c
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebx]
mov esi, dword ptr [esp + 07Ch]
push ecx
push edx
push esi
call near ptr _RpMatFXMaterialSetUVTransformMatrices
add esp, 0Ch
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
