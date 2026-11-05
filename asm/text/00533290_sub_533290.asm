.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _sub_533280:near
public _sub_533290
.text segment byte public use32 'CODE'
_sub_533290:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
or dword ptr [eax + 8], 040h
mov ecx, dword ptr [esp + 0Ch]
push ecx
push offset _sub_533280
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
