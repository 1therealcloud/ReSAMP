.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RxHeapAlloc:near
extern _RxHeapGetGlobalHeap:near
extern _Z10RwErrorSetP7RwError:near
extern _Z10RxHeapFreeP6RxHeapPv:near
extern _Z17RxPipelineExecuteP10RxPipelinePvi:near
extern _Z8_rwerroriz:near
extern unk_c9c078:byte
public _Z16RwIm3DRenderLineii
public loc_7ef989
public loc_7ef99e
.text segment byte public use32 'CODE'
_Z16RwIm3DRenderLineii:
sub esp, 8
push esi
push edi
call near ptr _RxHeapGetGlobalHeap
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edi, eax
mov eax, dword ptr ds:[unk_c9c078]
mov edx, dword ptr [eax + ecx*1 + 03Ch]
test edx, edx
je short loc_7ef99e
lea esi, [eax + ecx*1 + 044h]
mov eax, dword ptr [eax + ecx*1 + 010h]
push 4
push edi
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], 1
mov dword ptr [esi + 028h], 0
mov dword ptr [esi + 02Ch], 2
call near ptr _RxHeapAlloc
mov cx, word ptr [esp + 01Ch]
mov dword ptr [esi + 028h], eax
mov word ptr [eax], cx
mov edx, dword ptr [esi + 028h]
mov ax, word ptr [esp + 020h]
push 0
mov word ptr [edx + 2], ax
mov ecx, dword ptr [esi + 020h]
push esi
push ecx
call near ptr _Z17RxPipelineExecuteP10RxPipelinePvi
add esp, 014h
test eax, eax
je short loc_7ef989
mov edx, dword ptr [esi + 028h]
push edx
push edi
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
mov eax, 1
pop edi
pop esi
add esp, 8
ret
loc_7ef989:
mov eax, dword ptr [esi + 028h]
push eax
push edi
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7ef99e:
push 023h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
