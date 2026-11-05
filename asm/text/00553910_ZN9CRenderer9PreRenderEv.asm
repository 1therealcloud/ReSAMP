.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins12RenderEntityEPvf:near
extern _ZN5CHeli20SpecialHeliPreRenderEv:near
extern _ZN8CShadows24RenderExtraPlayerShadowsEv:near
extern _ZN9CRenderer18ms_aVisibleLodPtrsE:byte
extern _ZN9CRenderer19ms_nNoOfVisibleLodsE:byte
extern _ZN9CRenderer21ms_aVisibleEntityPtrsE:byte
extern _ZN9CRenderer23ms_aInVisibleEntityPtrsE:byte
extern _ZN9CRenderer23ms_aVisibleSuperLodPtrsE:byte
extern _ZN9CRenderer23ms_nNoOfVisibleEntitiesE:byte
extern _ZN9CRenderer24ms_nNoOfVisibleSuperLodsE:byte
extern _ZN9CRenderer25ms_nNoOfInVisibleEntitiesE:byte
extern unk_c88130:byte
extern unk_c88134:byte
extern unk_c88188:byte
extern unk_c8818c:byte
public _ZN9CRenderer9PreRenderEv
public loc_553920
public loc_553936
public loc_553941
public loc_553957
public loc_553962
public loc_553978
public loc_553983
public loc_553999
public loc_5539b1
public loc_5539c2
public loc_5539cd
public loc_5539e0
public loc_5539f1
public loc_5539fc
.text segment byte public use32 'CODE'
_ZN9CRenderer9PreRenderEv:
mov eax, dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE]
push ebx
push esi
xor esi, esi
test eax, eax
push edi
jle short loc_553936
mov edi, edi
loc_553920:
mov ecx, dword ptr [esi*4 + _ZN9CRenderer18ms_aVisibleLodPtrsE]
mov eax, dword ptr [ecx]
call dword ptr [eax + 044h]
mov eax, dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE]
inc esi
cmp esi, eax
jl short loc_553920
loc_553936:
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
xor esi, esi
test eax, eax
jle short loc_553957
loc_553941:
mov ecx, dword ptr [esi*4 + _ZN9CRenderer21ms_aVisibleEntityPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 044h]
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
inc esi
cmp esi, eax
jl short loc_553941
loc_553957:
mov eax, dword ptr ds:[_ZN9CRenderer24ms_nNoOfVisibleSuperLodsE]
xor esi, esi
test eax, eax
jle short loc_553978
loc_553962:
mov ecx, dword ptr [esi*4 + _ZN9CRenderer23ms_aVisibleSuperLodPtrsE]
mov eax, dword ptr [ecx]
call dword ptr [eax + 044h]
mov eax, dword ptr ds:[_ZN9CRenderer24ms_nNoOfVisibleSuperLodsE]
inc esi
cmp esi, eax
jl short loc_553962
loc_553978:
mov eax, dword ptr ds:[_ZN9CRenderer25ms_nNoOfInVisibleEntitiesE]
xor esi, esi
test eax, eax
jle short loc_553999
loc_553983:
mov ecx, dword ptr [esi*4 + _ZN9CRenderer23ms_aInVisibleEntityPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 044h]
mov eax, dword ptr ds:[_ZN9CRenderer25ms_nNoOfInVisibleEntitiesE]
inc esi
cmp esi, eax
jl short loc_553983
loc_553999:
mov esi, dword ptr ds:[unk_c88130]
cmp esi, offset unk_c88134
mov ebx, offset _ZN18CVisibilityPlugins12RenderEntityEPvf
mov edi, 0FFFDFFFFh
je short loc_5539cd
loc_5539b1:
cmp dword ptr [esi + 4], ebx
jne short loc_5539c2
mov eax, dword ptr [esi]
and dword ptr [eax + 01Ch], edi
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx]
call dword ptr [eax + 044h]
loc_5539c2:
mov esi, dword ptr [esi + 010h]
cmp esi, offset unk_c88134
jne short loc_5539b1
loc_5539cd:
mov esi, dword ptr ds:[unk_c88188]
cmp esi, offset unk_c8818c
je short loc_5539fc
jmp short loc_5539e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5539e0:
cmp dword ptr [esi + 4], ebx
jne short loc_5539f1
mov eax, dword ptr [esi]
and dword ptr [eax + 01Ch], edi
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx]
call dword ptr [edx + 044h]
loc_5539f1:
mov esi, dword ptr [esi + 010h]
cmp esi, offset unk_c8818c
jne short loc_5539e0
loc_5539fc:
call near ptr _ZN5CHeli20SpecialHeliPreRenderEv
pop edi
pop esi
pop ebx
jmp near ptr _ZN8CShadows24RenderExtraPlayerShadowsEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
