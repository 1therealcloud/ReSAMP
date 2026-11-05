.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
extern sub_6ff350:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN7CEntity13RenderEffectsEv
public loc_5342d2
public loc_5342ef
public loc_5342f4
public loc_534301
public loc_534306
public loc_534309
.text segment byte public use32 'CODE'
_ZN7CEntity13RenderEffectsEv:
test byte ptr [ecx + 01Fh], 1
je short loc_534309
movsx eax, word ptr [ecx + 022h]
push ebp
push esi
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx ebp, byte ptr [edi + 0Dh]
test ebp, ebp
jle short loc_534306
xor esi, esi
test ebp, ebp
jle short loc_534306
loc_5342d2:
push esi
mov ecx, edi
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
cmp byte ptr [eax + 0Ch], 7
jne short loc_534301
mov ecx, dword ptr ds:[unk_b6f03c]
test ecx, ecx
je short loc_5342ef
add ecx, 030h
jmp short loc_5342f4
loc_5342ef:
mov ecx, offset unk_b6f02c
loc_5342f4:
push ecx
mov ecx, dword ptr [eax + 02Ch]
push ecx
call near ptr sub_6ff350
add esp, 8
loc_534301:
inc esi
cmp esi, ebp
jl short loc_5342d2
loc_534306:
pop edi
pop esi
pop ebp
loc_534309:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
