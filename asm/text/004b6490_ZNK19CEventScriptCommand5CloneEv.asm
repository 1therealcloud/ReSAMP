.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _ZTV19CEventScriptCommand:byte
public _ZNK19CEventScriptCommand5CloneEv
public loc_4b64ca
.text segment byte public use32 'CODE'
_ZNK19CEventScriptCommand5CloneEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
call dword ptr [eax + 040h]
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
mov edi, eax
call near ptr CPool_CEvent_New
xor edx, edx
cmp eax, edx
je short loc_4b64ca
mov cl, byte ptr [esi + 014h]
mov esi, dword ptr [esi + 0Ch]
mov dword ptr [eax + 010h], edi
pop edi
mov dword ptr [eax + 0Ch], esi
mov dword ptr [eax + 4], edx
mov byte ptr [eax + 8], dl
mov dword ptr [eax], offset _ZTV19CEventScriptCommand
mov byte ptr [eax + 014h], cl
pop esi
ret
loc_4b64ca:
pop edi
xor eax, eax
pop esi
ret
db 090h
.text ends
end
