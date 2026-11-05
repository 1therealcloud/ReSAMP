.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtDictSchemaDestruct:near
extern _RwFreeListDestroy:near
extern __rpUVAnimDictSchema:byte
extern unk_c978f4:byte
extern unk_c978fc:byte
public _UVAnimClose
public loc_7cba56
.text segment byte public use32 'CODE'
_UVAnimClose:
mov ecx, dword ptr ds:[unk_c978fc]
push offset __rpUVAnimDictSchema
dec ecx
mov dword ptr ds:[unk_c978fc], ecx
call near ptr _RtDictSchemaDestruct
mov eax, dword ptr ds:[unk_c978f4]
add esp, 4
test eax, eax
je short loc_7cba56
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c978f4], 0
loc_7cba56:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
