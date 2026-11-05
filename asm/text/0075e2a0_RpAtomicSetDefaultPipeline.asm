.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc60:byte
public _RpAtomicSetDefaultPipeline
public loc_75e2bd
.text segment byte public use32 'CODE'
_RpAtomicSetDefaultPipeline:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_75e2bd
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 054h]
mov dword ptr [ecx + edx*1 + 03Ch], eax
ret
loc_75e2bd:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov dword ptr [edx + ecx*1 + 03Ch], eax
ret
db 090h,090h
.text ends
end
