.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager14ms_oldAreaCodeE:byte
extern _ZN17CEntryExitManager20ms_visibleEntityListE:byte
extern _ZN17CEntryExitManager21ms_numVisibleEntitiesE:byte
public _ZN17CEntryExitManager30ResetAreaCodeForVisibleObjectsEv
public loc_43ed8c
public loc_43eda9
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager30ResetAreaCodeForVisibleObjectsEv:
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE]
test eax, eax
je short loc_43eda9
lea esp, [esp]
loc_43ed8c:
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE]
mov cl, byte ptr ds:[_ZN17CEntryExitManager14ms_oldAreaCodeE]
dec eax
mov dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE], eax
mov eax, dword ptr [eax*4 + _ZN17CEntryExitManager20ms_visibleEntityListE]
mov byte ptr [eax + 02Fh], cl
jne short loc_43ed8c
loc_43eda9:
dec dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE]
ret
db 01Ah,0FCh,0FFh,037h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
