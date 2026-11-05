.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RwFrameCreatev:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10C3dMarkers15m_pRpClumpArrayE:byte
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix8SetUnityEv:near
extern dummy_722220:near
extern unk_c7c6e0:byte
public sub_722230
public loc_72226b
public loc_72227e
public loc_72228d
public loc_722293
.text segment byte public use32 'CODE'
sub_722230:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esi + 054h], eax
call near ptr _ZN7CMatrix8SetUnityEv
mov bp, word ptr [esp + 024h]
cmp bp, 2
mov dword ptr [esp + 020h], 0
jne short loc_72226b
mov edx, dword ptr ds:[unk_c7c6e0]
lea ecx, [esp + 020h]
push ecx
push offset dummy_722220
push edx
jmp short loc_722293
loc_72226b:
cmp bp, 3
jne short loc_72227e
mov ecx, dword ptr ds:[_ZN10C3dMarkers15m_pRpClumpArrayE]
lea eax, [esp + 020h]
push eax
jmp short loc_72228d
loc_72227e:
movzx eax, bp
mov ecx, dword ptr [eax*4 + _ZN10C3dMarkers15m_pRpClumpArrayE]
lea edx, [esp + 020h]
push edx
loc_72228d:
push offset dummy_722220
push ecx
loc_722293:
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 02Ch]
add esp, 0Ch
push edx
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov edi, eax
call near ptr _Z13RwFrameCreatev
push eax
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push 0
push edi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
mov ebx, dword ptr [edi + 018h]
or dword ptr [ebx + 8], 040h
add esp, 014h
mov dword ptr [esi + 048h], edi
mov eax, dword ptr [edi + 4]
push 0
add eax, 010h
push eax
mov ecx, esi
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [ebx + 020h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 028h]
mov ecx, eax
mov dword ptr [esi + 04Ch], edx
mov dl, byte ptr [esp + 02Ch]
mov dword ptr [esi + 06Ch], eax
mov al, byte ptr [esp + 030h]
mov dword ptr [esi + 068h], ecx
mov cl, byte ptr [esp + 034h]
mov byte ptr [esi + 058h], dl
mov dl, byte ptr [esp + 038h]
mov byte ptr [esi + 059h], al
mov ax, word ptr [esp + 03Ch]
mov byte ptr [esi + 05Ah], cl
mov ecx, dword ptr [esp + 040h]
mov byte ptr [esi + 05Bh], dl
mov dx, word ptr [esp + 044h]
mov word ptr [esi + 05Ch], ax
mov dword ptr [esi + 064h], ecx
mov word ptr [esi + 05Eh], dx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 060h], eax
lea ecx, [esi + 090h]
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov word ptr [esi + 050h], bp
mov dword ptr [esi + 08Ch], 0477FFF00h
mov dword ptr [ecx + 8], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 09Ch], eax
mov eax, dword ptr [esi + 048h]
pop edi
pop esi
test eax, eax
pop ebp
setne al
pop ebx
add esp, 0Ch
ret 028h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
