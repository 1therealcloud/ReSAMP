.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17RpMaterialDestroyP10RpMaterial:near
public _Z27_rpMaterialListDeinitializeP14RpMaterialList
public loc_74e168
public loc_74e180
public loc_74e199
.text segment byte public use32 'CODE'
_Z27_rpMaterialListDeinitializeP14RpMaterialList:
push ebp
mov ebp, dword ptr [esp + 8]
push edi
mov edi, dword ptr [ebp]
test edi, edi
je short loc_74e199
push ebx
mov ebx, dword ptr [ebp + 4]
push esi
xor esi, esi
test ebx, ebx
jle short loc_74e180
loc_74e168:
mov eax, dword ptr [edi + esi*4]
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
mov dword ptr [edi + esi*4], 0
inc esi
cmp esi, ebx
jl short loc_74e168
loc_74e180:
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [ebp], 0
pop esi
pop ebx
loc_74e199:
xor eax, eax
pop edi
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 8], eax
mov eax, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
