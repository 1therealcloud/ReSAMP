.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CurrentPresetView:byte
extern _NumPresetViews:byte
extern _PresetViews:byte
public _RsGetPresetViewDescription
public loc_619ad1
public loc_619add
public loc_619ae1
.text segment byte public use32 'CODE'
_RsGetPresetViewDescription:
mov ecx, dword ptr ds:[_NumPresetViews]
test ecx, ecx
je short loc_619ae1
mov edx, dword ptr ds:[_CurrentPresetView]
cmp edx, -1
je short loc_619ae1
mov eax, dword ptr ds:[_PresetViews]
sub ecx, edx
dec ecx
test ecx, ecx
jle short loc_619add
loc_619ad1:
test eax, eax
je short loc_619add
mov eax, dword ptr [eax + 020h]
dec ecx
test ecx, ecx
jg short loc_619ad1
loc_619add:
mov eax, dword ptr [eax + 01Ch]
ret
loc_619ae1:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
