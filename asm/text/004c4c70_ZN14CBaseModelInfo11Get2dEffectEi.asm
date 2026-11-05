.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17Get2DEffectAtomicP7RpClump:near
extern _ZN10CModelInfo16Get2dEffectStoreEv:near
extern g2dEffectPluginOffset:byte
public _ZN14CBaseModelInfo11Get2dEffectEi
public loc_4c4ca1
public loc_4c4cd4
public loc_4c4cd6
public loc_4c4cd8
public loc_4c4cf9
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo11Get2dEffectEi:
push ebx
push ebp
mov ebx, ecx
mov eax, dword ptr [ebx]
movzx ebp, byte ptr [ebx + 0Dh]
push esi
push edi
xor edi, edi
call dword ptr [eax + 024h]
cmp eax, 1
jne short loc_4c4ca1
mov eax, dword ptr [ebx + 01Ch]
test eax, eax
je short loc_4c4ca1
mov edi, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [ecx + edi*1]
test eax, eax
je short loc_4c4cd4
mov eax, dword ptr [eax]
jmp short loc_4c4cd6
loc_4c4ca1:
mov edx, dword ptr [ebx]
mov ecx, ebx
call dword ptr [edx + 024h]
cmp eax, 2
jne short loc_4c4cd8
mov eax, dword ptr [ebx + 01Ch]
test eax, eax
je short loc_4c4cd8
push eax
call near ptr _Z17Get2DEffectAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4c4cd8
mov edi, dword ptr [eax + 018h]
mov eax, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [eax + edi*1]
test eax, eax
je short loc_4c4cd4
mov eax, dword ptr [eax]
jmp short loc_4c4cd6
loc_4c4cd4:
xor eax, eax
loc_4c4cd6:
sub ebp, eax
loc_4c4cd8:
mov esi, dword ptr [esp + 014h]
cmp esi, ebp
jl short loc_4c4cf9
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov edx, dword ptr [ecx + edi*1]
sub esi, ebp
shl esi, 6
pop edi
lea eax, [esi + edx*1 + 4]
pop esi
pop ebp
pop ebx
ret 4
loc_4c4cf9:
call near ptr _ZN10CModelInfo16Get2dEffectStoreEv
movsx ecx, word ptr [ebx + 0Eh]
pop edi
add ecx, esi
pop esi
shl ecx, 6
pop ebp
lea eax, [ecx + eax*1 + 4]
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
