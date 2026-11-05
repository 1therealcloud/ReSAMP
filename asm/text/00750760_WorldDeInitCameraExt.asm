.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c925a4:byte
public _WorldDeInitCameraExt
public loc_750785
.text segment byte public use32 'CODE'
_WorldDeInitCameraExt:
mov eax, dword ptr ds:[unk_c925a4]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [eax + edi*1]
mov eax, dword ptr [eax + edi*1]
test eax, eax
je short loc_750785
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
loc_750785:
mov edx, dword ptr [esi + 010h]
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [edi + 018h], edx
mov eax, dword ptr [esi + 014h]
mov dword ptr [edi + 01Ch], eax
mov ecx, dword ptr [esi + 018h]
mov dword ptr [edi + 010h], ecx
mov eax, edi
pop edi
pop esi
ret
.text ends
end
