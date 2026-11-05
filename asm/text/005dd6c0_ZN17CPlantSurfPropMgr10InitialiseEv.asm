.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPlantSurfPropMgr13LoadPlantsDatEPKc:near
extern _ZN17CPlantSurfPropMgr13m_SurfPropTabE:byte
extern _ZN17CPlantSurfPropMgr16m_SurfPropPtrTabE:byte
extern _ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern aPlants_dat:byte
public _ZN17CPlantSurfPropMgr10InitialiseEv
public loc_5dd6ed
public loc_5dd6f1
public loc_5dd700
.text segment byte public use32 'CODE'
_ZN17CPlantSurfPropMgr10InitialiseEv:
sub esp, 8
push ebx
push ebp
push esi
push edi
xor ebx, ebx
mov ecx, 0B2h
xor eax, eax
mov edi, offset _ZN17CPlantSurfPropMgr16m_SurfPropPtrTabE
mov esi, offset _ZN17CPlantSurfPropMgr13m_SurfPropTabE
mov dword ptr ds:[_ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE], ebx
rep stosd
mov dword ptr [esp + 010h], esi
mov ebp, 03F800000h
jmp short loc_5dd6f1
loc_5dd6ed:
mov esi, dword ptr [esp + 010h]
loc_5dd6f1:
mov word ptr [esi], bx
add esi, 6
mov edi, 3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5dd700:
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 024h]
mov word ptr [esi - 2], 0FFFFh
mov word ptr [esi], bx
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
mov dword ptr [esi + 2], eax
mov byte ptr [esi + 6], 0FFh
mov byte ptr [esi + 7], bl
mov dword ptr [esi + 0Ah], ebp
mov dword ptr [esi + 0Eh], ebp
mov dword ptr [esi + 012h], ebx
mov dword ptr [esi + 016h], ebx
mov dword ptr [esi + 01Eh], ebx
mov dword ptr [esi + 022h], ebx
mov dword ptr [esi + 01Ah], ebx
add esi, 028h
dec edi
jne short loc_5dd700
mov eax, dword ptr [esp + 010h]
add eax, 07Ch
cmp eax, offset _ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE
mov dword ptr [esp + 010h], eax
jl short loc_5dd6ed
push offset aPlants_dat
call near ptr _ZN17CPlantSurfPropMgr13LoadPlantsDatEPKc
add esp, 4
pop edi
pop esi
test al, al
pop ebp
setne al
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
