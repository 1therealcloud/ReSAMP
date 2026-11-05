.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
public CPlaceable__GetMatrix
public loc_4119ab
.text segment byte public use32 'CODE'
CPlaceable__GetMatrix:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_4119ab
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_4119ab:
mov eax, dword ptr [esi + 014h]
pop esi
ret
.text ends
end
