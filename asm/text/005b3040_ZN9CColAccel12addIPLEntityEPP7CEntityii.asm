.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN9CColAccel13m_iCacheStateE:byte
extern _ZN9CColAccel14m_iNumIPLItemsE:byte
extern _ZN9CColAccel15mp_caccIPLItemsE:byte
extern unk_858fd8:byte
extern unk_b6f118:byte
public _ZN9CColAccel12addIPLEntityEPP7CEntityii
public loc_5b30a5
public loc_5b30ad
public loc_5b30c0
public loc_5b30cc
public loc_5b30d0
public loc_5b30f5
public loc_5b310a
public loc_5b3117
public loc_5b311b
public loc_5b3145
public loc_5b3149
.text segment byte public use32 'CODE'
_ZN9CColAccel12addIPLEntityEPP7CEntityii:
mov eax, dword ptr ds:[_ZN9CColAccel13m_iCacheStateE]
sub esp, 014h
cmp eax, 1
jne near ptr loc_5b3149
mov eax, dword ptr [esp + 020h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + eax*4]
mov edx, dword ptr [ecx + 030h]
movsx ebp, word ptr [edx + 022h]
mov bl, byte ptr [ecx + 034h]
test bl, bl
mov dword ptr [esp + 0Ch], eax
movsx eax, word ptr [ecx + 022h]
push edi
mov edi, eax
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], ebp
ja short loc_5b30a5
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 041h
jne short loc_5b30ad
loc_5b30a5:
mov dword ptr [esp + 020h], 8
loc_5b30ad:
mov ebx, dword ptr [esp + 02Ch]
xor eax, eax
test ebx, ebx
mov dword ptr [esp + 014h], 0FFFFFFFFh
jle short loc_5b30d0
nop
loc_5b30c0:
cmp dword ptr [esi + eax*4], edx
je short loc_5b30cc
inc eax
cmp eax, ebx
jl short loc_5b30c0
jmp short loc_5b30d0
loc_5b30cc:
mov dword ptr [esp + 014h], eax
loc_5b30d0:
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebx, 1
cmp byte ptr [edx + 034h], bl
jne short loc_5b310a
test dword ptr [ecx + 01Ch], 0100000h
je short loc_5b30f5
or dword ptr [esp + 020h], ebx
loc_5b30f5:
mov eax, dword ptr [eax + 014h]
cmp dword ptr [esi + 014h], eax
je short loc_5b311b
test eax, eax
je short loc_5b311b
mov eax, dword ptr [esp + 020h]
or eax, 2
jmp short loc_5b3117
loc_5b310a:
test byte ptr [eax + 012h], 020h
je short loc_5b311b
mov eax, dword ptr [esp + 020h]
or eax, 4
loc_5b3117:
mov dword ptr [esp + 020h], eax
loc_5b311b:
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_5b3145
mov eax, dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
mov edx, dword ptr ds:[_ZN9CColAccel15mp_caccIPLItemsE]
lea ecx, [eax + eax*4]
lea edi, [edx + ecx*4]
mov ecx, 5
lea esi, [esp + 010h]
rep movsd
inc dword ptr ds:[_ZN9CColAccel14m_iNumIPLItemsE]
loc_5b3145:
pop edi
pop esi
pop ebp
pop ebx
loc_5b3149:
add esp, 014h
ret
db 090h,090h,090h
.text ends
end
