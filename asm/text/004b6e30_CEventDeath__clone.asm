.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern __vt__CEventDeath:byte
public CEventDeath__clone
public loc_4b6e61
.text segment byte public use32 'CODE'
CEventDeath__clone:
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
test eax, eax
je short loc_4b6e61
mov ecx, dword ptr [esi + 010h]
mov dl, byte ptr [esi + 0Ch]
mov dword ptr [eax + 4], 0
mov byte ptr [eax + 8], 0
mov dword ptr [eax], offset __vt__CEventDeath
mov byte ptr [eax + 0Ch], dl
mov dword ptr [eax + 010h], ecx
pop esi
ret
loc_4b6e61:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
