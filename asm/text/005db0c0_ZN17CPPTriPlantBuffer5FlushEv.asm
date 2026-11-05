.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CGrassRenderer13DrawTriPlantsEP10PPTriPlantiPP8RpAtomicP11RwMatrixTag:near
extern _rand:near
extern _srand:near
public _ZN17CPPTriPlantBuffer5FlushEv
public loc_5db0dc
public loc_5db0e4
public loc_5db0ec
public loc_5db0f4
public loc_5db0fc
public loc_5db0fe
public loc_5db125
public loc_5db128
.text segment byte public use32 'CODE'
_ZN17CPPTriPlantBuffer5FlushEv:
push esi
mov esi, ecx
cmp dword ptr [esi], 0
db 07Eh,05Dh ; jle 0x5db125
mov eax, dword ptr [esi + 0B84h]
cmp eax, 3
push ebx
push edi
db 077h,027h ; ja 0x5db0fc
db 0FFh,024h,085h,028h,0B1h,05Dh,00h ; jmp dword ptr [eax*4 + 0x5db128]
loc_5db0dc:
mov edi, dword ptr [esi + 0B88h]
jmp short loc_5db0fe
loc_5db0e4:
mov edi, dword ptr [esi + 0B8Ch]
jmp short loc_5db0fe
loc_5db0ec:
mov edi, dword ptr [esi + 0B90h]
jmp short loc_5db0fe
loc_5db0f4:
mov edi, dword ptr [esi + 0B94h]
jmp short loc_5db0fe
loc_5db0fc:
xor edi, edi
loc_5db0fe:
call near ptr _rand
push 0
mov ebx, eax
mov eax, dword ptr [esi]
push edi
push eax
lea ecx, [esi + 4]
push ecx
call near ptr _ZN14CGrassRenderer13DrawTriPlantsEP10PPTriPlantiPP8RpAtomicP11RwMatrixTag
push ebx
mov dword ptr [esi], 0
call near ptr _srand
add esp, 014h
pop edi
pop ebx
loc_5db125:
pop esi
ret
db 090h
loc_5db128:
dd offset loc_5db0dc
db 0E4h,0B0h,05Dh,00h,0ECh,0B0h,05Dh,00h,0F4h,0B0h,05Dh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
