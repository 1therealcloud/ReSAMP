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
public _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
public loc_7ef59e
public loc_7ef5c6
public loc_7ef5da
public loc_7ef5ee
public loc_7ef60f
public loc_7ef616
public loc_7ef62a
public loc_7ef64b
public loc_7ef668
public loc_7ef688
public loc_7ef690
.text segment byte public use32 'CODE'
_Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:
mov eax, dword ptr ds:[unk_c9c078]
mov ecx, dword ptr ds:[_RwEngineInstance]
sub esp, 8
mov edx, dword ptr [eax + ecx*1 + 03Ch]
test edx, edx
db 0Fh,084h,0FEh,00h,00h,00h ; je 0x7ef668
push esi
lea esi, [eax + ecx*1 + 044h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 028h], ecx
mov ecx, dword ptr [esp + 018h]
lea edx, [eax - 1]
mov dword ptr [esi + 020h], 0
cmp edx, 4
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 02Ch], ecx
db 0Fh,087h,093h,00h,00h,00h ; ja 0x7ef62a
db 0FFh,024h,095h,090h,0F6h,07Eh,00h ; jmp dword ptr [edx*4 + 0x7ef690]
loc_7ef59e:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
push edi
mov edi, 3
mov edx, dword ptr [eax + edx*1 + 4]
mov eax, ecx
mov dword ptr [esi + 020h], edx
cdq
idiv edi
pop edi
sub ecx, edx
mov dword ptr [esi + 02Ch], ecx
jmp near ptr loc_7ef64b
loc_7ef5c6:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr [ecx + eax*1 + 8]
mov dword ptr [esi + 020h], edx
jmp short loc_7ef64b
loc_7ef5da:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr [ecx + eax*1 + 0Ch]
mov dword ptr [esi + 020h], edx
jmp short loc_7ef64b
loc_7ef5ee:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr [edx + eax*1 + 010h]
mov edx, ecx
and edx, 080000001h
mov dword ptr [esi + 020h], eax
jns short loc_7ef60f
dec edx
or edx, 0FFFFFFFEh
inc edx
loc_7ef60f:
sub ecx, edx
mov dword ptr [esi + 02Ch], ecx
jmp short loc_7ef64b
loc_7ef616:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr [ecx + eax*1 + 014h]
mov dword ptr [esi + 020h], edx
jmp short loc_7ef64b
loc_7ef62a:
push eax
push 025h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
loc_7ef64b:
mov ecx, dword ptr [esi + 020h]
push 0
push esi
push ecx
call near ptr _Z17RxPipelineExecuteP10RxPipelinePvi
add esp, 0Ch
test eax, eax
pop esi
je short loc_7ef688
mov eax, 1
add esp, 8
ret
loc_7ef668:
push 023h
mov dword ptr [esp + 4], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 4]
mov dword ptr [esp + 8], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ef688:
xor eax, eax
add esp, 8
ret
db 08Bh,0FFh
loc_7ef690:
dd offset loc_7ef5ee
db 016h,0F6h,07Eh,00h,09Eh,0F5h,07Eh,00h,0DAh,0F5h,07Eh,00h,0C6h,0F5h,07Eh,00h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
