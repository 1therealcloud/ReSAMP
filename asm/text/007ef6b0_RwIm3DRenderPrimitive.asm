.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RxHeapGetGlobalHeap:near
extern _Z10RwErrorSetP7RwError:near
extern _Z17RxPipelineExecuteP10RxPipelinePvi:near
extern _Z8_rwerroriz:near
extern unk_c9c078:byte
public _RwIm3DRenderPrimitive
public loc_7ef726
public loc_7ef73a
public loc_7ef74e
public loc_7ef762
public loc_7ef776
public loc_7ef78a
public loc_7ef7ab
public loc_7ef7c8
public loc_7ef7e8
public loc_7ef7f0
.text segment byte public use32 'CODE'
_RwIm3DRenderPrimitive:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
sub esp, 8
xor eax, eax
push esi
mov esi, dword ptr [edx + ecx*1 + 03Ch]
test esi, esi
setne al
mov esi, eax
call near ptr _RxHeapGetGlobalHeap
test esi, esi
db 0Fh,084h,0EEh,00h,00h,00h ; je 0x7ef7c8
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
push ebx
mov dword ptr [ecx + eax*1 + 064h], 0
lea esi, [ecx + eax*1 + 044h]
mov eax, dword ptr [esp + 014h]
xor edx, edx
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], 0
mov ecx, dword ptr ds:[_RwEngineInstance]
mov ebx, dword ptr ds:[unk_c9c078]
mov dx, word ptr [ebx + ecx*1 + 038h]
lea ecx, [eax - 1]
cmp ecx, 4
mov dword ptr [esi + 02Ch], edx
pop ebx
db 077h,06Bh ; ja 0x7ef78a
db 0FFh,024h,08Dh,0F0h,0F7h,07Eh,00h ; jmp dword ptr [ecx*4 + 0x7ef7f0]
loc_7ef726:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr [eax + edx*1 + 4]
mov dword ptr [esi + 020h], ecx
jmp short loc_7ef7ab
loc_7ef73a:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr [eax + edx*1 + 8]
mov dword ptr [esi + 020h], ecx
jmp short loc_7ef7ab
loc_7ef74e:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr [eax + edx*1 + 0Ch]
mov dword ptr [esi + 020h], ecx
jmp short loc_7ef7ab
loc_7ef762:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr [eax + edx*1 + 010h]
mov dword ptr [esi + 020h], ecx
jmp short loc_7ef7ab
loc_7ef776:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr [eax + edx*1 + 014h]
mov dword ptr [esi + 020h], ecx
jmp short loc_7ef7ab
loc_7ef78a:
push eax
push 025h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
loc_7ef7ab:
mov eax, dword ptr [esi + 020h]
push 0
push esi
push eax
call near ptr _Z17RxPipelineExecuteP10RxPipelinePvi
add esp, 0Ch
test eax, eax
je short loc_7ef7e8
mov eax, 1
pop esi
add esp, 8
ret
loc_7ef7c8:
push 023h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ef7e8:
xor eax, eax
pop esi
add esp, 8
ret
db 090h
loc_7ef7f0:
dd offset loc_7ef762
db 076h,0F7h,07Eh,00h,026h,0F7h,07Eh,00h,04Eh,0F7h,07Eh,00h,03Ah,0F7h,07Eh,00h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
