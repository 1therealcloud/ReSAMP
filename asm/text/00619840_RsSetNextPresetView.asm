.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CurrentPresetView:byte
extern _NumPresetViews:byte
extern _RsSetPresetView:near
public _RsSetNextPresetView
public loc_619868
public loc_619879
.text segment byte public use32 'CODE'
_RsSetNextPresetView:
mov edx, dword ptr [esp + 4]
test edx, edx
je short loc_619879
mov ecx, dword ptr ds:[_NumPresetViews]
test ecx, ecx
je short loc_619879
mov eax, dword ptr ds:[_CurrentPresetView]
inc eax
cmp eax, ecx
mov dword ptr ds:[_CurrentPresetView], eax
jl short loc_619868
xor eax, eax
mov dword ptr ds:[_CurrentPresetView], eax
loc_619868:
push eax
push edx
call near ptr _RsSetPresetView
add esp, 8
neg eax
sbb eax, eax
neg eax
ret
loc_619879:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
