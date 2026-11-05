.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CurrentPresetView:byte
extern _NumPresetViews:byte
extern _RsSetPresetView:near
public _RsSetPreviousPresetView
public loc_61989f
public loc_6198b5
.text segment byte public use32 'CODE'
_RsSetPreviousPresetView:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_6198b5
mov eax, dword ptr ds:[_NumPresetViews]
test eax, eax
je short loc_6198b5
dec dword ptr ds:[_CurrentPresetView]
jns short loc_61989f
dec eax
mov dword ptr ds:[_CurrentPresetView], eax
loc_61989f:
mov eax, dword ptr ds:[_CurrentPresetView]
push eax
push ecx
call near ptr _RsSetPresetView
add esp, 8
neg eax
sbb eax, eax
neg eax
ret
loc_6198b5:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
