.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _Z25RpMatFXMaterialGetEffectsPK10RpMaterial
public loc_812152
.text segment byte public use32 'CODE'
_Z25RpMatFXMaterialGetEffectsPK10RpMaterial:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
jne short loc_812152
ret
loc_812152:
mov eax, dword ptr [eax + 030h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
