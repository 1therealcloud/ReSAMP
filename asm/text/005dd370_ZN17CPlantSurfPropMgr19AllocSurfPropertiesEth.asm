.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPlantSurfPropMgr13m_SurfPropTabE:byte
extern _ZN17CPlantSurfPropMgr16m_SurfPropPtrTabE:byte
extern _ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE:byte
public _ZN17CPlantSurfPropMgr19AllocSurfPropertiesEth
public loc_5dd382
public loc_5dd385
.text segment byte public use32 'CODE'
_ZN17CPlantSurfPropMgr19AllocSurfPropertiesEth:
mov al, byte ptr [esp + 8]
test al, al
je short loc_5dd385
mov dword ptr ds:[_ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE], 0
loc_5dd382:
xor eax, eax
ret
loc_5dd385:
mov ecx, dword ptr ds:[_ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE]
cmp ecx, 039h
jae short loc_5dd382
mov eax, ecx
imul eax, eax, 07Ch
add eax, offset _ZN17CPlantSurfPropMgr13m_SurfPropTabE
inc ecx
mov dword ptr ds:[_ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE], ecx
movzx ecx, word ptr [esp + 4]
mov dword ptr [ecx*4 + _ZN17CPlantSurfPropMgr16m_SurfPropPtrTabE], eax
ret
db 090h,090h
.text ends
end
