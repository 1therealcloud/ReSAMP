.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern __vt__CEventFireNearby:byte
public CEventFireNearby__m40
public loc_4b7ab8
.text segment byte public use32 'CODE'
CEventFireNearby__m40:
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
xor ecx, ecx
cmp eax, ecx
je short loc_4b7ab8
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
add esi, 014h
mov byte ptr [eax + 0Ch], 1
mov word ptr [eax + 0Eh], 0C8h
mov word ptr [eax + 010h], 0FFFFh
mov dword ptr [eax], offset __vt__CEventFireNearby
mov edx, dword ptr [esi]
lea ecx, [eax + 014h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret
loc_4b7ab8:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
