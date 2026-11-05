.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PipelineNodeDestroy:near
extern _RwEngineInstance:byte
extern unk_c9bc60:byte
public _Z18_rxPipelineDestroyP10RxPipeline
public loc_805837
public loc_805848
public loc_805874
public loc_80588d
.text segment byte public use32 'CODE'
_Z18_rxPipelineDestroyP10RxPipeline:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_80588d
mov eax, dword ptr [esi + 4]
push edi
mov edi, dword ptr [esi + 8]
test eax, eax
jbe short loc_805848
push ebx
mov ebx, eax
loc_805837:
push esi
push edi
call near ptr _PipelineNodeDestroy
add esp, 8
add edi, 028h
dec ebx
jne short loc_805837
pop ebx
loc_805848:
mov eax, dword ptr [esi + 020h]
mov dword ptr [esi + 8], 0
test eax, eax
pop edi
je short loc_805874
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 020h], 0
mov dword ptr [esi + 024h], 0
loc_805874:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_80588d:
pop esi
ret
db 090h
.text ends
end
