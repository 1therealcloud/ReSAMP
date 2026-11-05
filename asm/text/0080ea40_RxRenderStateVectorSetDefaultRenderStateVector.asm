.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9bc60:byte
public _RxRenderStateVectorSetDefaultRenderStateVector
public loc_80ea7d
public loc_80eaaf
public loc_80eb00
.text segment byte public use32 'CODE'
_RxRenderStateVectorSetDefaultRenderStateVector:
mov eax, dword ptr [esp + 4]
sub esp, 8
push esi
xor esi, esi
cmp eax, esi
je near ptr loc_80eb00
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + 0150h]
cmp edx, 3
mov edx, dword ptr ds:[unk_c9bc60]
jne short loc_80ea7d
push edi
lea esi, [edx + ecx*1 + 4]
mov ecx, 0Bh
mov edi, eax
rep movsd
pop edi
pop esi
add esp, 8
ret
loc_80ea7d:
lea ecx, [edx + ecx*1 + 4]
cmp eax, ecx
je short loc_80eaaf
push 080000018h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
loc_80eaaf:
mov cl, 0FFh
mov edx, 1
mov byte ptr [esp + 010h], cl
mov byte ptr [esp + 011h], cl
mov byte ptr [esp + 012h], cl
mov byte ptr [esp + 013h], cl
mov ecx, 2
mov dword ptr [eax + 010h], esi
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 01Ch], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 024h], esi
mov dword ptr [eax], 7
mov dword ptr [eax + 8], 5
mov dword ptr [eax + 0Ch], 6
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 028h], ecx
pop esi
add esp, 8
ret
loc_80eb00:
push 080000016h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
