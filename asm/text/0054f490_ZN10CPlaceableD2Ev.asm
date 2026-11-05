.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable12RemoveMatrixEv:near
extern _ZTV10CPlaceable:byte
extern gDummyMatrix:byte
extern numMatrices:byte
public _ZN10CPlaceableD2Ev
public loc_54f4ab
.text segment byte public use32 'CODE'
_ZN10CPlaceableD2Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esi], offset _ZTV10CPlaceable
je short loc_54f4ab
call near ptr _ZN10CPlaceable12RemoveMatrixEv
dec dword ptr ds:[numMatrices]
loc_54f4ab:
mov dword ptr [esi + 014h], offset gDummyMatrix
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
