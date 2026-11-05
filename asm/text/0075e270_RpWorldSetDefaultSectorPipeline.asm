.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc60:byte
public _RpWorldSetDefaultSectorPipeline
public loc_75e28d
.text segment byte public use32 'CODE'
_RpWorldSetDefaultSectorPipeline:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_75e28d
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 058h]
mov dword ptr [ecx + edx*1 + 040h], eax
ret
loc_75e28d:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov dword ptr [edx + ecx*1 + 040h], eax
ret
db 090h,090h
.text ends
end
