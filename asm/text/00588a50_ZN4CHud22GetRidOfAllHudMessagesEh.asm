.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessageDisplayTime:byte
extern CHud__HelpMessagePermanence:byte
extern CHud__HelpMessageSound:byte
extern ZoneToPrint:byte
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN4CHud13m_HelpMessageE:byte
extern _ZN4CHud14m_VehicleStateE:byte
extern _ZN4CHud14m_pVehicleNameE:byte
extern _ZN4CHud15m_ZoneNameTimerE:byte
extern _ZN4CHud17m_LastHelpMessageE:byte
extern _ZN4CHud18m_HelpMessageQuickE:byte
extern _ZN4CHud18m_HelpMessageStateE:byte
extern _ZN4CHud18m_HelpMessageTimerE:byte
extern _ZN4CHud18m_VehicleFadeTimerE:byte
extern _ZN4CHud18m_VehicleNameTimerE:byte
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN4CHud21m_pVehicleNameToPrintE:byte
extern _ZN4CHud26bScriptDontDisplayAreaNameE:byte
extern _ZN4CHud9m_MessageE:byte
extern fZero:byte
extern statid:byte
extern unk_baa3dc:byte
extern unk_baa3e0:byte
extern unk_baa3ec:byte
extern unk_baa468:byte
extern unk_baa46c:byte
public _ZN4CHud22GetRidOfAllHudMessagesEh
public loc_588b00
public loc_588b25
public loc_588b30
.text segment byte public use32 'CODE'
_ZN4CHud22GetRidOfAllHudMessagesEh:
push ebx
xor ebx, ebx
push esi
push edi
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
mov dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE], ebx
mov dword ptr ds:[ZoneToPrint], ebx
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], ebx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE], ebx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ebx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], ebx
mov byte ptr ds:[CHud__HelpMessageSound], bl
mov word ptr ds:[statid], bx
mov word ptr ds:[unk_baa46c], 03E8h
mov dword ptr ds:[unk_baa468], eax
mov byte ptr ds:[CHud__HelpMessagePermanence], bl
mov dword ptr ds:[CHud__HelpMessageDisplayTime], 03F800000h
mov dword ptr ds:[_ZN4CHud14m_pVehicleNameE], ebx
mov dword ptr ds:[_ZN4CHud21m_pVehicleNameToPrintE], ebx
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], ebx
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], ebx
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], ebx
rep stosd
mov esi, offset _ZN4CHud12m_BigMessageE
mov edx, offset unk_baa3dc
mov edi, edi
loc_588b00:
fld dword ptr [edx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_588b30
cmp byte ptr [esp + 010h], bl
je short loc_588b25
cmp edx, offset unk_baa3e0
je short loc_588b30
cmp edx, offset unk_baa3ec
je short loc_588b30
loc_588b25:
mov ecx, 020h
xor eax, eax
mov edi, esi
rep stosd
loc_588b30:
add edx, 4
add esi, 080h
cmp edx, offset _ZN4CHud26bScriptDontDisplayAreaNameE
jl short loc_588b00
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
