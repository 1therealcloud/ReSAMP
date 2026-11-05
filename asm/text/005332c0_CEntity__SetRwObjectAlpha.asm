.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _sub_533280:near
extern _sub_533290:near
public CEntity__SetRwObjectAlpha
public loc_5332e6
public loc_533300
.text segment byte public use32 'CODE'
CEntity__SetRwObjectAlpha:
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_533300
movzx ecx, byte ptr [eax]
dec ecx
je short loc_5332e6
dec ecx
jne short loc_533300
mov ecx, dword ptr [esp + 4]
push ecx
push offset _sub_533290
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret 4
loc_5332e6:
mov eax, dword ptr [eax + 018h]
or dword ptr [eax + 8], 040h
mov edx, dword ptr [esp + 4]
push edx
push offset _sub_533280
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
loc_533300:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
