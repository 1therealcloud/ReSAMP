.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle16m_CurrentColoursE:byte
extern _ZN12CPostEffects14m_bNightVisionE:byte
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
extern unk_b7c4a4:byte
extern unk_b7c4a8:byte
extern unk_b7c4ac:byte
extern unk_b7c4b0:byte
extern unk_b7c4b4:byte
extern unk_b7c4c4:byte
extern unk_b7c4c6:byte
extern unk_b7c4c8:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_b7c4e8:byte
extern unk_b7c4ea:byte
extern unk_b7c4ec:byte
extern unk_b7c4f8:byte
extern unk_b7c53c:byte
extern unk_b7c540:byte
public _ZN10CTimeCycle30SetConstantParametersForPostFXEv
public loc_56028e
public loc_560323
.text segment byte public use32 'CODE'
_ZN10CTimeCycle30SetConstantParametersForPostFXEv:
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
je near ptr loc_560323
mov dl, byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE]
xor eax, eax
db 03Ah,0D0h ; cmp dl, al
mov ecx, 080h
je short loc_56028e
mov word ptr ds:[unk_b7c4e8], ax
mov word ptr ds:[unk_b7c4ea], ax
mov word ptr ds:[unk_b7c4ec], ax
mov dword ptr ds:[_ZN10CTimeCycle16m_CurrentColoursE], eax
mov dword ptr ds:[unk_b7c4a4], 03ECCCCCDh
mov dword ptr ds:[unk_b7c4a8], eax
mov dword ptr ds:[unk_b7c4ac], eax
mov dword ptr ds:[unk_b7c4b0], 03ECCCCCDh
mov dword ptr ds:[unk_b7c4b4], eax
mov word ptr ds:[unk_b7c4c4], ax
mov word ptr ds:[unk_b7c4c6], cx
mov word ptr ds:[unk_b7c4c8], ax
mov word ptr ds:[unk_b7c4ca], ax
mov word ptr ds:[unk_b7c4cc], cx
mov word ptr ds:[unk_b7c4ce], ax
loc_56028e:
cmp byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE], al
je near ptr loc_560323
mov word ptr ds:[unk_b7c4e8], ax
mov word ptr ds:[unk_b7c4ea], ax
mov word ptr ds:[unk_b7c4ec], ax
mov dword ptr ds:[unk_b7c4f8], 0
mov dword ptr ds:[unk_b7c53c], eax
mov word ptr ds:[unk_b7c540], ax
mov dword ptr ds:[_ZN10CTimeCycle16m_CurrentColoursE], 0
mov dword ptr ds:[unk_b7c4a4], 0
mov dword ptr ds:[unk_b7c4a8], 03F800000h
mov dword ptr ds:[unk_b7c4ac], 0
mov dword ptr ds:[unk_b7c4b0], 0
mov dword ptr ds:[unk_b7c4b4], 03F800000h
mov word ptr ds:[unk_b7c4c4], ax
mov word ptr ds:[unk_b7c4c6], ax
mov word ptr ds:[unk_b7c4c8], cx
mov word ptr ds:[unk_b7c4ca], ax
mov word ptr ds:[unk_b7c4cc], ax
mov word ptr ds:[unk_b7c4ce], cx
loc_560323:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
