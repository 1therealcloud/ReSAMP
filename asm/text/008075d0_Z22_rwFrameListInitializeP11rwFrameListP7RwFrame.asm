.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwFrameCountP7RwFrame:near
extern _Z8_rwerroriz:near
extern _breadthFirst:near
public _Z22_rwFrameListInitializeP11rwFrameListP7RwFrame
public loc_807632
public loc_807686
.text segment byte public use32 'CODE'
_Z22_rwFrameListInitializeP11rwFrameListP7RwFrame:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
push esi
call near ptr _Z12RwFrameCountP7RwFrame
mov ebp, eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 04000Eh
lea ebx, [ebp*4]
push ebx
call dword ptr [eax + 0134h]
mov edi, eax
add esp, 0Ch
test edi, edi
jne short loc_807632
push ebx
push 080000013h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_807632:
test esi, esi
mov dword ptr [esp + 020h], edi
je short loc_807686
mov dword ptr [edi], esi
mov edx, dword ptr [esp + 020h]
mov esi, dword ptr [esi + 098h]
mov eax, 4
add edx, eax
test esi, esi
mov dword ptr [esp + 020h], edx
je short loc_807686
mov dword ptr [edx], esi
mov edx, dword ptr [esp + 020h]
add edx, eax
lea ecx, [esp + 020h]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [esi + 09Ch]
push eax
push ecx
call near ptr _breadthFirst
mov edx, dword ptr [esi + 098h]
lea eax, [esp + 028h]
push edx
push eax
call near ptr _breadthFirst
add esp, 010h
loc_807686:
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], edi
pop edi
mov dword ptr [eax + 4], ebp
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
