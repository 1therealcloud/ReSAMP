.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _RxPipelineNodeCreateInitData
public loc_805ecd
public loc_805f19
.text segment byte public use32 'CODE'
_RxPipelineNodeCreateInitData:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_805ecd
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 020h], 0
mov dword ptr [esi + 024h], 0
loc_805ecd:
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030409h
push edi
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr [esi + 020h], eax
test eax, eax
jne short loc_805f19
push edi
push 080000013h
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_805f19:
mov dword ptr [esi + 024h], edi
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
