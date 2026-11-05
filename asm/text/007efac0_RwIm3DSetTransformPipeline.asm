.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9c078:byte
public _RwIm3DSetTransformPipeline
public loc_7efae6
.text segment byte public use32 'CODE'
_RwIm3DSetTransformPipeline:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7efae6
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr [ecx + eax*1]
ret
loc_7efae6:
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 01Ch]
mov dword ptr [eax + ecx*1], edx
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
mov eax, dword ptr [eax + edx*1]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
