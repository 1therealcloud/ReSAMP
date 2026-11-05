.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN9CColAccel13m_iCacheStateE:byte
extern _ZN9CColAccel14m_iNumColItemsE:byte
extern _ZN9CColAccel15mp_caccColItemsE:byte
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelnwEj:near
extern _ZN9CColStore17IncludeModelIndexEii:near
extern _eh_handler_5b2cc0:near
public _ZN9CColAccel12cacheLoadColEv
public loc_5b2d00
public loc_5b2d37
public loc_5b2d39
public loc_5b2db4
public loc_5b2db5
.text segment byte public use32 'CODE'
_ZN9CColAccel12cacheLoadColEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5b2cc0
push eax
mov eax, dword ptr ds:[_ZN9CColAccel13m_iCacheStateE]
mov dword ptr fs:[0], esp
sub esp, 8
cmp eax, 2
jne near ptr loc_5b2db5
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
push ebp
xor ebp, ebp
test eax, eax
jle near ptr loc_5b2db4
push ebx
push esi
push edi
xor ebx, ebx
jmp short loc_5b2d00
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b2d00:
mov eax, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
mov ecx, dword ptr [ebx + eax*1 + 028h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push 030h
mov dword ptr [esp + 014h], edx
call near ptr _ZN9CColModelnwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_5b2d37
mov ecx, eax
call near ptr _ZN9CColModelC2Ev
jmp short loc_5b2d39
loc_5b2d37:
xor eax, eax
loc_5b2d39:
mov ecx, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
lea esi, [ebx + ecx*1]
mov edi, eax
mov ecx, 0Ah
rep movsd
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
mov cl, byte ptr [ebx + edx*1 + 02Ch]
mov byte ptr [eax + 028h], cl
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
mov cl, byte ptr [ebx + edx*1 + 02Dh]
mov dl, byte ptr [eax + 029h]
xor cl, dl
and cl, 1
xor dl, cl
mov ecx, dword ptr [esp + 010h]
push 1
push eax
mov dword ptr [esp + 028h], 0FFFFFFFFh
mov byte ptr [eax + 029h], dl
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
mov eax, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
mov edx, dword ptr [ebx + eax*1 + 028h]
movzx eax, byte ptr [ebx + eax*1 + 02Ch]
push edx
and eax, 0FFh
push eax
call near ptr _ZN9CColStore17IncludeModelIndexEii
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
add esp, 8
inc ebp
add ebx, 030h
cmp ebp, eax
jl near ptr loc_5b2d00
pop edi
pop esi
pop ebx
loc_5b2db4:
pop ebp
loc_5b2db5:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
