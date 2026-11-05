.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessageDisplayTime:byte
extern CHud__HelpMessagePermanence:byte
extern CHud__HelpMessageSound:byte
extern CounterFlashTimer:byte
extern CounterOnLastFrame:byte
extern EnableClock:byte
extern TimerFlashTimer:byte
extern TimerOnLastFrame:byte
extern ZoneToPrint:byte
extern _?StyledText6_TimeOnScreen:byte
extern _?TimeForNextStyledText6:byte
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN4CHud13m_HelpMessageE:byte
extern _ZN4CHud13m_ItemToFlashE:byte
extern _ZN4CHud14m_VehicleStateE:byte
extern _ZN4CHud14m_pVehicleNameE:byte
extern _ZN4CHud15m_ZoneNameTimerE:byte
extern _ZN4CHud15m_pLastZoneNameE:byte
extern _ZN4CHud17m_LastHelpMessageE:byte
extern _ZN4CHud18m_HelpMessageQuickE:byte
extern _ZN4CHud18m_HelpMessageStateE:byte
extern _ZN4CHud18m_HelpMessageTimerE:byte
extern _ZN4CHud18m_VehicleFadeTimerE:byte
extern _ZN4CHud18m_VehicleNameTimerE:byte
extern _ZN4CHud18m_pLastVehicleNameE:byte
extern _ZN4CHud19m_Wants_To_Draw_HudE:byte
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN4CHud21m_pVehicleNameToPrintE:byte
extern _ZN4CHud23bScriptDontDisplayRadarE:byte
extern _ZN4CHud25m_Wants_To_Draw_3dMarkersE:byte
extern _ZN4CHud26bScriptDontDisplayAreaNameE:byte
extern _ZN4CHud29bScriptDontDisplayVehicleNameE:byte
extern _ZN4CHud31bScriptForceDisplayWithCountersE:byte
extern _ZN4CHud9m_MessageE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern statid:byte
extern textBoxWidth:byte
extern textBoxYOffset:byte
extern unk_b7ce54:byte
extern unk_b7ce7c:byte
extern unk_baa390:byte
extern unk_baa39c:byte
extern unk_baa3dc:byte
extern unk_baa3fc:byte
extern unk_baa404:byte
extern unk_baa408:byte
extern unk_baa40c:byte
extern unk_baa410:byte
extern unk_baa414:byte
extern unk_baa418:byte
extern unk_baa41c:byte
extern unk_baa420:byte
extern unk_baa424:byte
extern unk_baa428:byte
extern unk_baa42c:byte
extern unk_baa430:byte
extern unk_baa434:byte
extern unk_baa438:byte
extern unk_baa43c:byte
extern unk_baa440:byte
extern unk_baa468:byte
extern unk_baa46c:byte
extern unk_bab1e0:byte
public _ZN4CHud12ReInitialiseEv
.text segment byte public use32 'CODE'
_ZN4CHud12ReInitialiseEv:
push edi
xor edx, edx
xor eax, eax
mov ecx, 064h
mov edi, offset _ZN4CHud20m_HelpMessageToPrintE
rep stosd
mov ecx, 064h
mov edi, offset _ZN4CHud17m_LastHelpMessageE
rep stosd
mov ecx, 064h
mov edi, offset _ZN4CHud13m_HelpMessageE
rep stosd
mov ecx, 064h
mov edi, offset _ZN4CHud9m_MessageE
rep stosd
mov ecx, 0E0h
mov edi, offset _ZN4CHud12m_BigMessageE
rep stosd
mov dword ptr ds:[unk_baa468], eax
mov ecx, 7
mov edi, offset unk_baa3dc
rep stosd
mov dword ptr ds:[CounterFlashTimer], eax
mov dword ptr ds:[unk_baa390], eax
mov dword ptr ds:[unk_baa39c], eax
mov dword ptr ds:[_?TimeForNextStyledText6], eax
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce7c]
mov eax, dword ptr [eax + unk_b7ce54]
mov dword ptr ds:[unk_baa440], ecx
mov ecx, 5
mov byte ptr ds:[_ZN4CHud19m_Wants_To_Draw_HudE], 1
mov byte ptr ds:[_ZN4CHud25m_Wants_To_Draw_3dMarkersE], 1
mov dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE], edx
mov dword ptr ds:[ZoneToPrint], edx
mov dword ptr ds:[_ZN4CHud15m_pLastZoneNameE], edx
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], edx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE], edx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], edx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], edx
mov byte ptr ds:[CHud__HelpMessageSound], dl
mov word ptr ds:[statid], dx
mov word ptr ds:[unk_baa46c], 03E8h
mov byte ptr ds:[CHud__HelpMessagePermanence], dl
mov dword ptr ds:[CHud__HelpMessageDisplayTime], 03F800000h
mov dword ptr ds:[textBoxWidth], 043480000h
mov dword ptr ds:[_ZN4CHud14m_pVehicleNameE], edx
mov dword ptr ds:[_ZN4CHud18m_pLastVehicleNameE], edx
mov dword ptr ds:[_ZN4CHud21m_pVehicleNameToPrintE], edx
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], edx
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], edx
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], edx
mov dword ptr ds:[CounterOnLastFrame], edx
mov byte ptr ds:[TimerOnLastFrame], dl
mov word ptr ds:[TimerFlashTimer], dx
mov byte ptr ds:[_ZN4CHud23bScriptDontDisplayRadarE], dl
mov byte ptr ds:[_ZN4CHud31bScriptForceDisplayWithCountersE], dl
mov byte ptr ds:[_ZN4CHud29bScriptDontDisplayVehicleNameE], dl
mov byte ptr ds:[_ZN4CHud26bScriptDontDisplayAreaNameE], dl
mov word ptr ds:[_ZN4CHud13m_ItemToFlashE], 0FFFFh
mov dword ptr ds:[textBoxYOffset], 043160000h
mov word ptr ds:[unk_bab1e0], dx
mov word ptr ds:[_?StyledText6_TimeOnScreen], dx
mov dword ptr ds:[unk_baa43c], edx
mov dword ptr ds:[unk_baa438], edx
mov dword ptr ds:[unk_baa434], ecx
mov dword ptr ds:[unk_baa430], eax
mov dword ptr ds:[unk_baa42c], edx
mov dword ptr ds:[unk_baa428], edx
mov dword ptr ds:[unk_baa424], ecx
mov dword ptr ds:[unk_baa420], edx
mov dword ptr ds:[unk_baa41c], edx
mov dword ptr ds:[unk_baa418], edx
mov dword ptr ds:[unk_baa414], ecx
mov dword ptr ds:[unk_baa410], edx
mov dword ptr ds:[unk_baa40c], edx
mov dword ptr ds:[unk_baa408], edx
mov dword ptr ds:[unk_baa404], ecx
mov dword ptr ds:[EnableClock], 1
mov dword ptr ds:[unk_baa3fc], edx
pop edi
ret
db 090h,090h,090h
.text ends
end
