.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CTagManager6AddTagEP7CEntity:near
extern _ZN7CEntity19HasPreRenderEffectsEv:near
public _ZN7CEntity21SetModelIndexNoCreateEj
public loc_53373d
public loc_53374a
public loc_533782
.text segment byte public use32 'CODE'
_ZN7CEntity21SetModelIndexNoCreateEj:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, ecx
mov word ptr [esi + 022h], ax
call near ptr _ZN7CEntity19HasPreRenderEffectsEv
mov edx, dword ptr [esi + 01Ch]
movzx eax, al
shl eax, 015h
xor eax, edx
and eax, 0200000h
xor edx, eax
mov dword ptr [esi + 01Ch], edx
test byte ptr [edi + 012h], 2
mov eax, edx
je short loc_53373d
or eax, 04000h
mov dword ptr [esi + 01Ch], eax
loc_53373d:
test byte ptr [edi + 012h], 040h
jne short loc_53374a
and dword ptr [esi + 01Ch], 0F7FFFFFFh
loc_53374a:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
test eax, eax
je short loc_533782
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
test byte ptr [eax + 013h], 080h
jne short loc_533782
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
movzx eax, word ptr [eax + 012h]
and eax, 07800h
cmp eax, 03000h
jne short loc_533782
push esi
call near ptr _ZN11CTagManager6AddTagEP7CEntity
add esp, 4
loc_533782:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
