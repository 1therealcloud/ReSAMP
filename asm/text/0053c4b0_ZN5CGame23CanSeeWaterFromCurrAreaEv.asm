.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame8currAreaE:byte
public _ZN5CGame23CanSeeWaterFromCurrAreaEv
public loc_53c4c1
.text segment byte public use32 'CODE'
_ZN5CGame23CanSeeWaterFromCurrAreaEv:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_53c4c1
cmp eax, 5
je short loc_53c4c1
xor eax, eax
ret
loc_53c4c1:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
