.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr18OpenFileForWritingEPKc:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CColAccel11m_colBoundsE:byte
extern _ZN9CColAccel13m_iCacheStateE:byte
extern _ZN9CColAccel13mp_cCacheNameE:byte
extern _ZN9CColAccel14m_iNumColItemsE:byte
extern _ZN9CColAccel14m_iNumIPLItemsE:byte
extern _ZN9CColAccel14m_iNumSectionsE:byte
extern _ZN9CColAccel14m_iSectionSizeE:byte
extern _ZN9CColAccel15m_iNumColBoundsE:byte
extern _ZN9CColAccel15mp_caccColItemsE:byte
extern _ZN9CColAccel15mp_caccIPLItemsE:byte
extern _ZN9CColAccel9m_iplDefsE:byte
extern _ZdaPv:near
public _ZN9CColAccel8endCacheEv
public loc_5b2ba1
public loc_5b2bbb
public loc_5b2bd3
.text segment byte public use32 'CODE'
_ZN9CColAccel8endCacheEv:
cmp dword ptr ds:[_ZN9CColAccel13m_iCacheStateE], 1
push esi
jne near ptr loc_5b2ba1
mov eax, dword ptr ds:[_ZN9CColAccel13mp_cCacheNameE]
push eax
call near ptr _ZN8CFileMgr18OpenFileForWritingEPKc
push 4
mov esi, eax
push offset _ZN9CColAccel14m_iNumColItemsE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumColItemsE]
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
lea ecx, [eax + eax*2]
shl ecx, 4
push ecx
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 4
push offset _ZN9CColAccel14m_iNumSectionsE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumSectionsE]
mov edx, dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE]
lea ecx, [eax*4]
push ecx
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr ds:[_ZN9CColAccel9m_iplDefsE]
push 03400h
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 040h
push 4
push offset _ZN9CColAccel15m_iNumColBoundsE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr ds:[_ZN9CColAccel15m_iNumColBoundsE]
mov edx, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
lea ecx, [eax + eax*2]
shl ecx, 3
push ecx
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 4
push offset _ZN9CColAccel14m_iNumIPLItemsE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
mov ecx, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
lea eax, [eax + eax*4]
shl eax, 2
push eax
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 034h
loc_5b2ba1:
mov eax, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
xor esi, esi
cmp eax, esi
je short loc_5b2bbb
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE], esi
loc_5b2bbb:
mov eax, dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE]
cmp eax, esi
je short loc_5b2bd3
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN9CColAccel15mp_caccColItemsE], esi
loc_5b2bd3:
mov edx, dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE]
push edx
call near ptr _ZdaPv
mov eax, dword ptr ds:[_ZN9CColAccel9m_iplDefsE]
push eax
mov dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE], esi
call near ptr _ZdaPv
mov ecx, dword ptr ds:[_ZN9CColAccel11m_colBoundsE]
push ecx
mov dword ptr ds:[_ZN9CColAccel9m_iplDefsE], esi
call near ptr _ZdaPv
add esp, 0Ch
mov dword ptr ds:[_ZN9CColAccel11m_colBoundsE], esi
mov dword ptr ds:[_ZN9CColAccel13m_iCacheStateE], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
