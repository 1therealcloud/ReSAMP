.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17RxPipelineExecuteP10RxPipelinePvi:near
extern unk_c9bc60:byte
public __rpSectorDefaultRenderCallBack
public loc_74eed3
public loc_74eef4
.text segment byte public use32 'CODE'
__rpSectorDefaultRenderCallBack:
push esi
mov esi, dword ptr [esp + 8]
cmp word ptr [esi + 084h], 0
ja short loc_74eed3
mov eax, esi
pop esi
ret
loc_74eed3:
mov eax, dword ptr [esi + 07Ch]
test eax, eax
jne short loc_74eef4
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + 4]
mov eax, dword ptr [eax + 06Ch]
test eax, eax
jne short loc_74eef4
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [edx + ecx*1 + 040h]
loc_74eef4:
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
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
