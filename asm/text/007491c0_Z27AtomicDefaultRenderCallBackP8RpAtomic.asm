.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17RxPipelineExecuteP10RxPipelinePvi:near
extern unk_c9bc60:byte
public _Z27AtomicDefaultRenderCallBackP8RpAtomic
public loc_7491db
.text segment byte public use32 'CODE'
_Z27AtomicDefaultRenderCallBackP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 06Ch]
test eax, eax
jne short loc_7491db
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [ecx + eax*1 + 03Ch]
loc_7491db:
push 1
push esi
push eax
call near ptr _Z17RxPipelineExecuteP10RxPipelinePvi
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
db 090h
.text ends
end
