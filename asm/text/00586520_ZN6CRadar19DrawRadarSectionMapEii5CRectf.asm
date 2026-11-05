.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15GetFirstTextureP15RwTexDictionary:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _im2DRenderPrimitive:near
extern gRadarTextures:byte
public _ZN6CRadar19DrawRadarSectionMapEii5CRectf
public loc_586532
public loc_586534
public loc_58657a
public loc_586582
public loc_586640
.text segment byte public use32 'CODE'
_ZN6CRadar19DrawRadarSectionMapEii5CRectf:
mov edx, dword ptr [esp + 4]
sub esp, 8
xor cl, cl
test edx, edx
jl short loc_586532
cmp edx, 0Bh
jle short loc_586534
loc_586532:
mov cl, 1
loc_586534:
mov eax, dword ptr [esp + 010h]
test eax, eax
jl near ptr loc_586640
cmp eax, 0Bh
jg near ptr loc_586640
test cl, cl
jne near ptr loc_586640
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
mov eax, dword ptr [eax*4 + gRadarTextures]
cmp eax, -1
je near ptr loc_586640
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_58657a
xor eax, eax
jmp short loc_586582
loc_58657a:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_586582:
mov eax, dword ptr [eax]
test eax, eax
je near ptr loc_586640
push eax
call near ptr _Z15GetFirstTextureP15RwTexDictionary
add esp, 4
test eax, eax
je near ptr loc_586640
mov edx, dword ptr [eax]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
add esp, 8
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 024h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 020h
loc_586640:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
