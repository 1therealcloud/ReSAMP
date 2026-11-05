.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _radToDeg:byte
public _ZN14CTrafficLights20FindTrafficLightTypeEP7CEntity
public loc_49d540
public loc_49d55a
.text segment byte public use32 'CODE'
_ZN14CTrafficLights20FindTrafficLightTypeEP7CEntity:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
jne short loc_49d540
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_49d540:
mov edi, dword ptr [esi + 014h]
test edi, edi
jne short loc_49d55a
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_49d55a:
mov esi, dword ptr [esi + 014h]
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [esi + 010h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
add esp, 8
fmul dword ptr ds:[_radToDeg]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
