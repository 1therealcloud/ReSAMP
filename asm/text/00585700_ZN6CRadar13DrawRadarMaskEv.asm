.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:near
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d15SetMaskVerticesEiPff:near
extern _im2DRenderPrimitive:near
extern unk_858f1c:byte
public _ZN6CRadar13DrawRadarMaskEv
public loc_5857d2
public loc_585820
public loc_585850
.text segment byte public use32 'CODE'
_ZN6CRadar13DrawRadarMaskEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 06Ch
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
push edi
push 0
push 1
mov dword ptr [esp + 020h], 0BF800000h
mov dword ptr [esp + 024h], 03F800000h
mov dword ptr [esp + 028h], 03F800000h
mov dword ptr [esp + 02Ch], 03F800000h
mov dword ptr [esp + 030h], 03F800000h
mov dword ptr [esp + 034h], 0BF800000h
mov dword ptr [esp + 038h], 0BF800000h
mov dword ptr [esp + 03Ch], 0BF800000h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 8
push 01Dh
call dword ptr [eax + 020h]
add esp, 010h
xor edx, edx
loc_5857d2:
lea ecx, [esp + edx*1 + 018h]
push ecx
lea eax, [esp + edx*1 + 03Ch]
push eax
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
add edx, 8
add esp, 8
cmp edx, 020h
jl short loc_5857d2
mov ecx, dword ptr ds:[_RwEngineInstance]
fld dword ptr [ecx + 01Ch]
push ecx
lea edx, [esp + 03Ch]
fstp dword ptr [esp]
push edx
push 4
call near ptr _ZN9CSprite2d15SetMaskVerticesEiPff
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 018h
lea esi, [esp + 018h]
mov ebx, 4
nop
loc_585820:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov dword ptr [esp + 010h], eax
lea edx, [esp + 010h]
lea eax, [esp + 038h]
push edx
push eax
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
add esp, 8
xor edx, edx
mov dword ptr [esp + 0Ch], edx
lea edi, [esp + 040h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_585850:
fild dword ptr [esp + 0Ch]
lea ecx, [esp + 010h]
push ecx
push edi
fmul dword ptr ds:[unk_858f1c]
fld st(0)
fcos
fmul dword ptr [esi]
fstp dword ptr [esp + 018h]
fsin
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
add esp, 8
inc edx
add edi, 8
cmp edx, 7
mov dword ptr [esp + 0Ch], edx
jl short loc_585850
mov edx, dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
push edx
lea eax, [esp + 03Ch]
push eax
push 8
call near ptr _ZN9CSprite2d15SetMaskVerticesEiPff
push 8
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 018h
add esi, 8
dec ebx
jne near ptr loc_585820
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 01Dh
call dword ptr [ecx + 020h]
add esp, 8
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h
.text ends
end
