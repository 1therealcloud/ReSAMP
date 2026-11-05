.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9c078:byte
public _RwIm3DGetRenderPipeline
public loc_7ef9fd
public loc_7efa11
public loc_7efa25
public loc_7efa3a
public loc_7efa4e
public loc_7efa62
public loc_7efa77
public loc_7efaa0
.text segment byte public use32 'CODE'
_RwIm3DGetRenderPipeline:
mov ecx, dword ptr [esp + 4]
sub esp, 8
push esi
lea eax, [ecx - 1]
xor esi, esi
cmp eax, 5
db 0Fh,087h,081h,00h,00h,00h ; ja 0x7efa77
db 0FFh,024h,085h,0A0h,0FAh,07Eh,00h ; jmp dword ptr [eax*4 + 0x7efaa0]
loc_7ef9fd:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [ecx + eax*1 + 4]
add esp, 8
ret
loc_7efa11:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [eax + edx*1 + 8]
add esp, 8
ret
loc_7efa25:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [edx + ecx*1 + 0Ch]
add esp, 8
ret
loc_7efa3a:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [ecx + eax*1 + 010h]
add esp, 8
ret
loc_7efa4e:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [eax + edx*1 + 014h]
add esp, 8
ret
loc_7efa62:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [edx + ecx*1 + 018h]
add esp, 8
ret
loc_7efa77:
push ecx
push 025h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
mov eax, esi
pop esi
add esp, 8
ret
db 090h
loc_7efaa0:
dd offset loc_7efa3a
db 04Eh,0FAh,07Eh,00h,0FDh,0F9h,07Eh,00h,025h,0FAh,07Eh,00h,011h,0FAh,07Eh,00h
db 062h,0FAh,07Eh,00h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
