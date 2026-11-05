.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools16ms_pColModelPoolE:byte
extern _ZN9CColAccel11m_colBoundsE:byte
extern _ZN9CColAccel14m_iSectionSizeE:byte
extern _ZN9CColAccel17m_iCachingColSizeE:byte
extern _ZN9CColAccel9m_iplDefsE:byte
extern _Znaj:near
public _ZN9CColAccel10startCacheEv
public loc_5b31e2
public loc_5b31f5
public loc_5b31f7
public loc_5b3215
public loc_5b322e
.text segment byte public use32 'CODE'
_ZN9CColAccel10startCacheEv:
mov eax, dword ptr ds:[_ZN6CPools16ms_pColModelPoolE]
mov ecx, dword ptr [eax + 8]
push esi
push edi
push 0100h
mov dword ptr ds:[_ZN9CColAccel17m_iCachingColSizeE], ecx
call near ptr _Znaj
push 03400h
mov dword ptr ds:[_ZN9CColAccel14m_iSectionSizeE], eax
call near ptr _Znaj
add esp, 8
test eax, eax
mov esi, 049742400h
mov edi, 0C9742400h
je short loc_5b31f5
lea ecx, [eax + 8]
mov edx, 0100h
loc_5b31e2:
mov dword ptr [ecx - 8], esi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx], edi
mov dword ptr [ecx - 4], edi
add ecx, 034h
dec edx
jne short loc_5b31e2
jmp short loc_5b31f7
loc_5b31f5:
xor eax, eax
loc_5b31f7:
push 01800h
mov dword ptr ds:[_ZN9CColAccel9m_iplDefsE], eax
call near ptr _Znaj
add esp, 4
test eax, eax
je short loc_5b322e
lea ecx, [eax + 8]
mov edx, 0100h
loc_5b3215:
mov dword ptr [ecx - 8], esi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx], edi
mov dword ptr [ecx - 4], edi
add ecx, 018h
dec edx
jne short loc_5b3215
pop edi
mov dword ptr ds:[_ZN9CColAccel11m_colBoundsE], eax
pop esi
ret
loc_5b322e:
xor eax, eax
pop edi
mov dword ptr ds:[_ZN9CColAccel11m_colBoundsE], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
