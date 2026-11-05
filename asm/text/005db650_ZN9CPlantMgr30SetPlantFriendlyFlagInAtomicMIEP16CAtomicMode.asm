.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14SurfaceInfos_c13CreatesPlantsEj:near
extern _ZN14SurfaceInfos_c14CreatesObjectsEj:near
extern g_surfaceInfos:byte
public _ZN9CPlantMgr30SetPlantFriendlyFlagInAtomicMIEP16CAtomicModelInfo
public loc_5db66c
public loc_5db670
public loc_5db680
public loc_5db6b2
public loc_5db6b9
.text segment byte public use32 'CODE'
_ZN9CPlantMgr30SetPlantFriendlyFlagInAtomicMIEP16CAtomicModelInfo:
mov eax, dword ptr [esp + 4]
and byte ptr [eax + 013h], 0FDh
mov eax, dword ptr [eax + 014h]
push ebx
mov ebx, dword ptr [eax + 02Ch]
test ebx, ebx
je short loc_5db66c
mov ax, word ptr [ebx + 4]
test ax, ax
jne short loc_5db670
loc_5db66c:
xor al, al
pop ebx
ret
loc_5db670:
push ebp
push esi
movsx ebp, ax
push edi
xor edi, edi
test ebp, ebp
jle short loc_5db6b2
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5db680:
mov ecx, dword ptr [ebx + 018h]
movzx edx, byte ptr [ecx + edi*8 + 6]
lea esi, [ecx + edi*8]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c13CreatesPlantsEj
test al, al
jne short loc_5db6b9
movzx eax, byte ptr [esi + 6]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c14CreatesObjectsEj
test al, al
jne short loc_5db6b9
inc edi
cmp edi, ebp
jl short loc_5db680
loc_5db6b2:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5db6b9:
mov eax, dword ptr [esp + 014h]
or byte ptr [eax + 013h], 2
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
