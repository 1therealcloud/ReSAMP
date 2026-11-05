.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CRealTimeShadowManager20ReturnRealTimeShadowEP15CRealTimeShadow:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern g_realTimeShadowMan:byte
public _ZN7CReplay38EmptyPedsAndVehiclePools_NoDestructorsEv
public loc_45d3b0
public loc_45d3d1
public loc_45d3d5
public loc_45d3e4
public loc_45d41b
public loc_45d41f
.text segment byte public use32 'CODE'
_ZN7CReplay38EmptyPedsAndVehiclePools_NoDestructorsEv:
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_45d3d5
mov ebx, esi
imul ebx, ebx, 0A18h
nop
loc_45d3b0:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebx, 0A18h
test cl, cl
js short loc_45d3d1
mov eax, dword ptr [edi]
add eax, ebx
je short loc_45d3d1
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
add esp, 4
loc_45d3d1:
test esi, esi
jne short loc_45d3b0
loc_45d3d5:
mov edi, dword ptr [ebp + 8]
test edi, edi
je short loc_45d41f
mov ebx, edi
imul ebx, ebx, 07C4h
loc_45d3e4:
mov ecx, dword ptr [ebp + 4]
mov al, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebx, 07C4h
test al, al
js short loc_45d41b
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_45d41b
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov esi, dword ptr [esi + 0134h]
add esp, 4
test esi, esi
je short loc_45d41b
push esi
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager20ReturnRealTimeShadowEP15CRealTimeShadow
loc_45d41b:
test edi, edi
jne short loc_45d3e4
loc_45d41f:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
