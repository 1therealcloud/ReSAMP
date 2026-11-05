.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_JELLYFISH:byte
extern MI_JELLYFISH01:byte
extern _RwEngineInstance:byte
extern _Z13RpClumpRenderP7RpClump:near
extern _ZN10CStreaming12RenderEntityEP5CLinkIP7CEntityE:near
extern _ZN11CTagManager14RenderTagForPCEP8RpAtomic:near
extern _ZN11CTagManager5IsTagEPK7CEntity:near
extern _ZN7CEntity13RenderEffectsEv:near
public _ZN7CEntity6RenderEv
public loc_534340
public loc_534362
public loc_534382
public loc_53439c
public loc_5343a1
public loc_5343d1
public loc_5343e4
public loc_5343eb
.text segment byte public use32 'CODE'
_ZN7CEntity6RenderEv:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_5343eb
cmp byte ptr [eax], 1
jne short loc_534340
push esi
call near ptr _ZN11CTagManager5IsTagEPK7CEntity
add esp, 4
test al, al
je short loc_534340
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN11CTagManager14RenderTagForPCEP8RpAtomic
add esp, 4
pop esi
pop ecx
ret
loc_534340:
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[MI_JELLYFISH]
cmp eax, ecx
mov dword ptr [esp + 4], 0
je short loc_534362
movzx edx, word ptr ds:[MI_JELLYFISH01]
cmp eax, edx
jne short loc_534382
loc_534362:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 4]
push eax
push 01Eh
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 01Eh
call dword ptr [edx + 020h]
add esp, 010h
loc_534382:
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 018h]
or edx, 02000h
mov dword ptr [esi + 01Ch], edx
cmp byte ptr [eax], 1
push eax
jne short loc_53439c
call dword ptr [eax + 048h]
jmp short loc_5343a1
loc_53439c:
call near ptr _Z13RpClumpRenderP7RpClump
loc_5343a1:
mov eax, dword ptr [esi + 028h]
add esp, 4
push eax
call near ptr _ZN10CStreaming12RenderEntityEP5CLinkIP7CEntityE
add esp, 4
mov ecx, esi
call near ptr _ZN7CEntity13RenderEffectsEv
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[MI_JELLYFISH]
cmp eax, ecx
je short loc_5343d1
movzx edx, word ptr ds:[MI_JELLYFISH01]
cmp eax, edx
jne short loc_5343e4
loc_5343d1:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 01Eh
call dword ptr [ecx + 020h]
add esp, 8
loc_5343e4:
and dword ptr [esi + 01Ch], 0FFFFDFFFh
loc_5343eb:
pop esi
pop ecx
ret
db 090h,090h
.text ends
end
