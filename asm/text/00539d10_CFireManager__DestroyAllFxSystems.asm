.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern g_fxMan:byte
public CFireManager__DestroyAllFxSystems
public loc_539d20
public loc_539d3d
.text segment byte public use32 'CODE'
CFireManager__DestroyAllFxSystems:
push esi
push edi
lea esi, [ecx + 024h]
mov edi, 03Ch
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_539d20:
test byte ptr [esi - 024h], 1
je short loc_539d3d
mov eax, dword ptr [esi]
test eax, eax
je short loc_539d3d
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [esi], 0
loc_539d3d:
add esi, 028h
dec edi
jne short loc_539d20
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
