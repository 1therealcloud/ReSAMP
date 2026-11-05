.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel13m_iCacheStateE:byte
extern _ZN9CColAccel14m_iNumColItemsE:byte
extern _ZN9CColAccel15mp_caccColItemsE:byte
public _ZN9CColAccel11addCacheColEiRK9CColModel
public loc_5b2cbc
.text segment byte public use32 'CODE'
_ZN9CColAccel11addCacheColEiRK9CColModel:
mov eax, dword ptr ds:[_ZN9CColAccel13m_iCacheStateE]
sub esp, 028h
cmp eax, 1
jne near ptr loc_5b2cbc
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
mov ecx, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
mov edx, dword ptr [esp + 02Ch]
lea eax, [eax + eax*2]
push esi
shl eax, 4
mov dword ptr [eax + ecx*1 + 028h], edx
mov eax, dword ptr [esp + 034h]
push edi
mov esi, eax
mov ecx, 0Ah
lea edi, [esp + 8]
rep movsd
mov ecx, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
mov esi, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
lea edi, [ecx + ecx*2]
shl edi, 4
add edi, esi
mov ecx, 0Ah
lea esi, [esp + 8]
rep movsd
mov ecx, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
mov dl, byte ptr [eax + 028h]
mov esi, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
lea ecx, [ecx + ecx*2]
shl ecx, 4
mov byte ptr [ecx + esi*1 + 02Ch], dl
mov cl, byte ptr [eax + 029h]
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
and cl, 1
shl edx, 4
mov byte ptr [edx + eax*1 + 02Dh], cl
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
inc eax
pop edi
mov dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE], eax
pop esi
loc_5b2cbc:
add esp, 028h
ret
.text ends
end
