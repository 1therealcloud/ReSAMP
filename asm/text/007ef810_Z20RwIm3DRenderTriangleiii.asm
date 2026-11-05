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
public _Z20RwIm3DRenderTriangleiii
public loc_7ef8bb
public loc_7ef8d0
.text segment byte public use32 'CODE'
_Z20RwIm3DRenderTriangleiii:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
sub esp, 8
xor eax, eax
push esi
mov esi, dword ptr [edx + ecx*1 + 03Ch]
test esi, esi
setne al
push edi
mov esi, eax
call near ptr _RxHeapGetGlobalHeap
test esi, esi
mov edi, eax
je near ptr loc_7ef8d0
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push edi
lea esi, [eax + ecx*1 + 044h]
mov eax, dword ptr [eax + ecx*1 + 4]
mov dword ptr [esi + 020h], eax
mov eax, 3
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], 0
mov dword ptr [esi + 02Ch], eax
call near ptr _RxHeapAlloc
mov cx, word ptr [esp + 01Ch]
mov dword ptr [esi + 028h], eax
mov word ptr [eax], cx
mov edx, dword ptr [esi + 028h]
mov ax, word ptr [esp + 020h]
push 0
mov word ptr [edx + 2], ax
mov ecx, dword ptr [esi + 028h]
mov dx, word ptr [esp + 028h]
push esi
mov word ptr [ecx + 4], dx
mov eax, dword ptr [esi + 020h]
push eax
call near ptr _Z17RxPipelineExecuteP10RxPipelinePvi
add esp, 014h
test eax, eax
je short loc_7ef8bb
mov ecx, dword ptr [esi + 028h]
push ecx
push edi
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
mov eax, 1
pop edi
pop esi
add esp, 8
ret
loc_7ef8bb:
mov edx, dword ptr [esi + 028h]
push edx
push edi
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7ef8d0:
push 023h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
