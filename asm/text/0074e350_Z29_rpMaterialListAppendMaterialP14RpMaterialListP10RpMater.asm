.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial
public loc_74e382
public loc_74e3a6
public loc_74e3b5
public loc_74e3e6
.text segment byte public use32 'CODE'
_Z29_rpMaterialListAppendMaterialP14RpMaterialListP10RpMaterial:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 4]
cmp eax, ecx
jle short loc_74e382
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 018h]
pop edi
mov dword ptr [edx + ecx*4], eax
inc word ptr [eax + 018h]
mov eax, dword ptr [esi + 4]
inc eax
mov dword ptr [esi + 4], eax
mov esi, eax
lea eax, [esi - 1]
pop esi
add esp, 8
ret
loc_74e382:
lea edi, [eax*4 + 050h]
mov eax, dword ptr [esi]
push 01030008h
push edi
test eax, eax
je short loc_74e3a6
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 013Ch]
add esp, 0Ch
jmp short loc_74e3b5
loc_74e3a6:
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0134h]
add esp, 8
loc_74e3b5:
test eax, eax
jne short loc_74e3e6
push edi
push 080000013h
mov dword ptr [esp + 010h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
or eax, 0FFFFFFFFh
pop edi
pop esi
add esp, 8
ret
loc_74e3e6:
mov edi, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [esp + 018h]
add edi, 014h
mov dword ptr [esi], eax
mov dword ptr [esi + 8], edi
mov dword ptr [eax + edx*4], ecx
inc word ptr [ecx + 018h]
mov eax, dword ptr [esi + 4]
pop edi
inc eax
mov dword ptr [esi + 4], eax
mov esi, eax
lea eax, [esi - 1]
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
