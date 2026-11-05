.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z17RxPipelineExecuteP10RxPipelinePvi:near
extern _Z8_rwerroriz:near
extern unk_c9c078:byte
public _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
public loc_7ef47f
public loc_7ef486
.text segment byte public use32 'CODE'
_Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:
mov eax, dword ptr [esp + 8]
sub esp, 8
cmp eax, 010000h
push esi
jbe short loc_7ef486
push 032h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ef47f:
xor eax, eax
pop esi
add esp, 8
ret
loc_7ef486:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [esp + 010h]
push 1
mov word ptr [ecx + edx*1 + 038h], ax
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + ecx*1 + 03Ch], esi
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + eax*1 + 040h], 024h
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + edx*1 + 048h], eax
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr ds:[_RwEngineInstance]
or ecx, 018h
mov dword ptr [edx + eax*1 + 044h], ecx
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea edx, [eax + ecx*1 + 038h]
mov eax, dword ptr [eax + ecx*1]
push edx
push eax
call near ptr _Z17RxPipelineExecuteP10RxPipelinePvi
add esp, 0Ch
test eax, eax
je near ptr loc_7ef47f
mov eax, esi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
