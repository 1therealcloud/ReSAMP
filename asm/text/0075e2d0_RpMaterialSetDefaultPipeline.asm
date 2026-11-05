.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc60:byte
public _RpMaterialSetDefaultPipeline
public loc_75e2ed
.text segment byte public use32 'CODE'
_RpMaterialSetDefaultPipeline:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_75e2ed
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 05Ch]
mov dword ptr [ecx + edx*1 + 044h], eax
ret
loc_75e2ed:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov dword ptr [edx + ecx*1 + 044h], eax
ret
db 090h,090h
.text ends
end
