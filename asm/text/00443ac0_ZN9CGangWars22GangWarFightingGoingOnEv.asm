.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars5StateE:byte
extern _ZN9CGangWars6State2E:byte
public _ZN9CGangWars22GangWarFightingGoingOnEv
public loc_443ad5
.text segment byte public use32 'CODE'
_ZN9CGangWars22GangWarFightingGoingOnEv:
mov eax, dword ptr ds:[_ZN9CGangWars5StateE]
test eax, eax
jne short loc_443ad5
cmp dword ptr ds:[_ZN9CGangWars6State2E], 2
je short loc_443ad5
xor eax, eax
ret
loc_443ad5:
mov eax, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
