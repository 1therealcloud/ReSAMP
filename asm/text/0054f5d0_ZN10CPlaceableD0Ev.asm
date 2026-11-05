.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable12RemoveMatrixEv:near
extern _ZTV10CPlaceable:byte
extern _ZdlPv:near
extern gDummyMatrix:byte
extern numMatrices:byte
public _ZN10CPlaceableD0Ev
public loc_54f5eb
public loc_54f602
.text segment byte public use32 'CODE'
_ZN10CPlaceableD0Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esi], offset _ZTV10CPlaceable
je short loc_54f5eb
call near ptr _ZN10CPlaceable12RemoveMatrixEv
dec dword ptr ds:[numMatrices]
loc_54f5eb:
test byte ptr [esp + 8], 1
mov dword ptr [esi + 014h], offset gDummyMatrix
je short loc_54f602
push esi
call near ptr _ZdlPv
add esp, 4
loc_54f602:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
