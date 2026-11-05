.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN14CBaseModelInfo20DeleteCollisionModelEv:near
extern _ZN9CColAccel13m_iCacheStateE:byte
extern _ZN9CColAccel14m_iNumIPLItemsE:byte
extern _ZN9CColAccel14m_iNumSectionsE:byte
extern _ZN9CColAccel14m_iSectionSizeE:byte
extern _ZN9CColAccel15mp_caccIPLItemsE:byte
public _ZN9CColAccel15cacheIPLSectionEPP7CEntityi
public loc_5b2f40
public loc_5b2f65
public loc_5b2f8a
public loc_5b2fb2
public loc_5b2ff1
public loc_5b300e
public loc_5b301b
public loc_5b303a
.text segment byte public use32 'CODE'
_ZN9CColAccel15cacheIPLSectionEPP7CEntityi:
mov eax, dword ptr ds:[_ZN9CColAccel13m_iCacheStateE]
cmp eax, 2
jne near ptr loc_5b301b
mov ecx, dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE]
mov edx, dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE]
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
push esi
cmp eax, dword ptr [ecx + edx*4]
jge near ptr loc_5b300e
push ebp
mov ebp, dword ptr [esp + 0Ch]
push edi
nop
loc_5b2f40:
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*4]
test byte ptr [ecx + 010h], 1
je short loc_5b2f65
mov eax, dword ptr [ecx + 4]
mov eax, dword ptr [ebp + eax*4]
or dword ptr [eax + 01Ch], 0100000h
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
loc_5b2f65:
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*4]
test byte ptr [ecx + 010h], 8
je short loc_5b2f8a
mov eax, dword ptr [ecx + 8]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
or byte ptr [eax + 012h], 020h
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
loc_5b2f8a:
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*4]
test byte ptr [ecx + 010h], 4
je short loc_5b2fb2
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [ecx + 018h], 043C80000h
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
loc_5b2fb2:
mov ecx, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
lea edx, [eax + eax*4]
lea ecx, [ecx + edx*4]
test byte ptr [ecx + 010h], 2
je short loc_5b2ff1
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 8]
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, esi
call near ptr _ZN14CBaseModelInfo20DeleteCollisionModelEv
mov ecx, dword ptr [edi + 014h]
push 0
push ecx
mov ecx, esi
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
loc_5b2ff1:
mov edx, dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE]
mov ecx, dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE]
inc eax
mov dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE], eax
cmp eax, dword ptr [edx + ecx*4]
jl near ptr loc_5b2f40
pop edi
pop ebp
loc_5b300e:
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE]
inc eax
pop esi
mov dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE], eax
ret
loc_5b301b:
cmp eax, 1
jne short loc_5b303a
mov edx, dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE]
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
mov ecx, dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE]
mov dword ptr [ecx + edx*4], eax
inc dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE]
loc_5b303a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
