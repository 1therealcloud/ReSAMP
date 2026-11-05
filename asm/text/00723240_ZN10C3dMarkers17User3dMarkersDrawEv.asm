.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13RpClumpRenderP7RpClump:near
extern _Z16RwFrameTranslateP7RwFramePK5RwV3d15RwOpCombineType:near
extern _Z18RwFrameSetIdentityP7RwFrame:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10C3dMarkers14m_angleDiamondE:byte
extern callback:near
extern unk_858c84:byte
extern unk_8595ec:byte
extern unk_c4028c:byte
extern unk_c40290:byte
extern unk_c40294:byte
extern unk_c7c620:byte
extern unk_c7c621:byte
extern unk_c7c622:byte
extern unk_c7c623:byte
extern unk_c7c6f0:byte
extern unk_c8025c:byte
extern unk_c802e8:byte
public _ZN10C3dMarkers17User3dMarkersDrawEv
public loc_723250
public loc_7232b9
public loc_72333e
public loc_72338c
.text segment byte public use32 'CODE'
_ZN10C3dMarkers17User3dMarkersDrawEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
xor bl, bl
mov esi, offset unk_c8025c
mov edi, edi
loc_723250:
mov al, byte ptr [esi - 4]
test al, al
je near ptr loc_72333e
test bl, bl
jne short loc_7232b9
mov eax, dword ptr ds:[_RwEngineInstance]
push offset unk_c4028c
push 014h
call dword ptr [eax + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset unk_c40290
push 6
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push offset unk_c40294
push 8
call dword ptr [edx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [edx + 020h]
add esp, 030h
mov bl, 1
loc_7232b9:
fld dword ptr ds:[_ZN10C3dMarkers14m_angleDiamondE]
mov edi, dword ptr ds:[unk_c7c6f0]
fmul dword ptr ds:[unk_8595ec]
mov eax, esi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fsin
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov ebp, dword ptr [edi + 4]
push ebp
fmul dword ptr ds:[unk_858c84]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _Z18RwFrameSetIdentityP7RwFrame
push 0
lea ecx, [esp + 018h]
push ecx
push ebp
call near ptr _Z16RwFrameTranslateP7RwFramePK5RwV3d15RwOpCombineType
mov dl, byte ptr [esi + 0Ch]
mov al, byte ptr [esi + 010h]
mov cl, byte ptr [esi + 014h]
push 0
push offset callback
push edi
mov byte ptr ds:[unk_c7c620], dl
mov byte ptr ds:[unk_c7c621], al
mov byte ptr ds:[unk_c7c622], cl
mov byte ptr ds:[unk_c7c623], 0FFh
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push edi
call near ptr _Z13RpClumpRenderP7RpClump
add esp, 020h
loc_72333e:
add esi, 01Ch
cmp esi, offset unk_c802e8
jl near ptr loc_723250
pop edi
pop esi
pop ebp
test bl, bl
pop ebx
je short loc_72338c
mov edx, dword ptr ds:[unk_c4028c]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 014h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[unk_c40290]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[unk_c40294]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 8
call dword ptr [ecx + 020h]
add esp, 018h
loc_72338c:
add esp, 0Ch
ret
.text ends
end
