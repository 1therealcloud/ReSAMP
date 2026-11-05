.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimRegisterInterpolationScheme:near
extern _RtDictSchemaInit:near
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rpUVAnimCustomDataFreeListBlockSize:byte
extern __rpUVAnimCustomDataFreeListPreallocBlocks:byte
extern __rpUVAnimDictSchema:byte
extern __rpUVAnimLinearInterpolatorInfo:byte
extern __rpUVAnimParamInterpolatorInf:byte
extern unk_c978f4:byte
extern unk_c978fc:byte
public _UVAnimOpen
public loc_7cb9e3
public loc_7cb9e7
.text segment byte public use32 'CODE'
_UVAnimOpen:
mov eax, dword ptr ds:[unk_c978f4]
mov ecx, dword ptr ds:[__rpUVAnimCustomDataFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rpUVAnimCustomDataFreeListBlockSize]
push esi
push 040135h
push eax
push ecx
push 4
push edx
push 044h
call near ptr _RwFreeListCreateAndPreallocateSpace
add esp, 018h
mov dword ptr ds:[unk_c978f4], eax
test eax, eax
jne short loc_7cb9e3
xor esi, esi
jmp short loc_7cb9e7
loc_7cb9e3:
mov esi, dword ptr [esp + 8]
loc_7cb9e7:
push offset __rpUVAnimDictSchema
call near ptr _RtDictSchemaInit
push offset __rpUVAnimLinearInterpolatorInfo
call near ptr _RtAnimRegisterInterpolationScheme
push offset __rpUVAnimParamInterpolatorInf
call near ptr _RtAnimRegisterInterpolationScheme
mov eax, dword ptr ds:[unk_c978fc]
add esp, 0Ch
inc eax
mov dword ptr ds:[unk_c978fc], eax
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
